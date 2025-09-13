# config/initializers/actiontext_patch.rb
ActiveSupport.on_load(:after_initialize) do
  if !ActionText::ContentHelper.allowed_tags
    ActionText::ContentHelper.allowed_tags = [
      "iframe",
      # "action-text-attachment"
    ]
  else
    ActionText::ContentHelper.allowed_tags << "iframe"
    # ActionText::ContentHelper.allowed_tags << "action-text-attachment"
  end
end
