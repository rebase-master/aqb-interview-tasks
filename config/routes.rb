Rails.application.routes.draw do
  post "create_user_posts" => "users#create"
  get "list_posts" => "users#list_posts"
  put "update_post/:post_id" => "users#update_post"
end
