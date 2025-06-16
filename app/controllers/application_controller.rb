class ApplicationController < ActionController::Base
  include Authentication

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def redirect_to_external(url, opts = {})
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.action(:perform_redirect, url)
      end

      format.html do
        redirect_to url, opts
      end
    end
  end

  helper_method def inline_svg_tag(path, extra_class: nil, **opts)
    opts = {class: ["inline-block *:h-full", extra_class]}.merge(opts)

    helpers.tag.span(
      Rails.root.join("app/assets/images", path).read.html_safe,
      **opts
    )
  end
end
