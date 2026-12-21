# frozen_string_literal: true

module Gslide
  # Helpers for converting API key styles, kept inside the gem namespace
  # so core classes such as String and Object are not modified.
  module KeyTransform
    module_function

    # "pageObjectId" => "page_object_id"
    def snake_case(str)
      str.gsub(/::/, '/').
        gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2').
        gsub(/([a-z\d])([A-Z])/, '\1_\2').
        tr("-", "_").
        downcase
    end

    # "page_object_id" => "pageObjectId"
    def lower_camel_case(str)
      str.split('_').inject { |m, p| m + p.capitalize }
    end

    # Recursively rewrites Hash keys (inside nested Hashes and Arrays) with the block.
    #   KeyTransform.convert_keys(options) { |k| KeyTransform.lower_camel_case(k.to_s) }
    def convert_keys(obj, &blk)
      case obj
      when Array
        obj.map { |v| convert_keys(v, &blk) }
      when Hash
        obj.to_h { |k, v| [blk.call(k), convert_keys(v, &blk)] }
      else
        obj
      end
    end
  end
end
