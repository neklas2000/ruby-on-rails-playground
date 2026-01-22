class ApplicationController < ActionController::API
  class_attribute :serializer_class, :model_class

  before_action :setup_serializer_class, :setup_model_class

  include ActionController::Cookies

  protected
    def report(status_code, error_code, options:)
      error = ApiErrors.retrieve_error status_code, error_code, options: options

      render json: {
        data: nil,
        error: {
          statusCode: status_code,
          code: "#{status_code}-#{error_code.to_s.rjust(3, "0")}",
          message: error[:message],
          description: error[:description]
        }
      }, status: status_code
    end

    def serialize(data, includes: [], fields: {}, status: 200, location: nil)
      render json: @serializer.new(data, include: includes, fields: fields).serializable_hash, status: status, location: location
    end

    def parse_payload
      payload_json = request.body.read

      return Hash.new unless payload_json

      parsed_payload = JSON.parse payload_json

      unless parsed_payload.is_a? Hash
        render json: ActionController::BadRequest.new("Expected the payload to be an object"), status: :bad_request
        return
      end

      unless parsed_payload.has_key?("data")
        render json: ActionController::BadRequest.new("Expected the payload to contain key 'data'"), status: :bad_request
        return
      end

      parsed_payload["data"].transform_keys { |key| key.to_s.split(/(?=[A-Z])/).map(&:downcase).join("_") }
    end

    def json_api_sparse_fieldsets
      return {} unless params[:fields]

      params[:fields].permit!.to_h.each_with_object({}) do |(table, fields), acc|
        table_class = table.to_s.classify.constantize
        allowed = table_class.column_names.map(&:to_sym) || []
        table = table.to_sym

        acc[table] = fields
                       .split(",")
                       .map { |field| field.split(/(?=[A-Z])/).map(&:downcase).join("_").to_sym }
                       .select { |field| allowed.include?(field) }
                       .map { |field| to_camel_case field.to_s }
      end
    end

    def json_api_serializer_includes
      json_api_raw_includes
        .map { |relation| relation.include?(".") ? relation : relation.to_sym }
        .select { |relation| filter_include relation, @allowed_relations }
    end

    def json_api_active_record_includes
      tree = {}

      json_api_raw_includes.each do |path|
        parts = path.split(".").map(&:to_sym)
        current = tree

        parts.each do |part|
          current[part] ||= {}
          current = current[part]
        end
      end

      tree
    end

  private
    def setup_serializer_class
      @serializer = self.class.serializer_class
    end

    def setup_model_class
      unless self.class.model_class
        @allowed_relations = []
        return
      end

      @allowed_relations = self.class.model_class.reflect_on_all_associations
    end

    def json_api_raw_includes
      return [] unless params[:include]

      params[:include]
        .split(",")
        .map(&:strip)
    end

    def to_camel_case(snake_case)
      parts = snake_case.split("_")

      parts[0] + parts.slice(1..-1).map!(&:capitalize).join
    end

    def filter_include(relation, allowed_relations)
      allowed_relations_sym = allowed_relations.map(&:name.to_sym)

      if relation.is_a?(Symbol)
        return allowed_relations_sym.include? relation
      end

      relation_parts = relation.split(".").map(&:to_sym)

      return false unless allowed_relations_sym.include?(relation_parts[0])

      if relation_parts.length > 2
        relation = relation_parts.slice(1..-1).join(".")
      else
        relation = relation_parts[1]
      end

      allowed_relations = allowed_relations
        .select { |allowed_relation| allowed_relation.name.to_sym == relation_parts[0] }
        .first
        .klass
        .reflect_on_all_associations

      filter_include relation, allowed_relations
    end
end
