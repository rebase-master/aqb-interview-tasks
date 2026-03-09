class UsersController < ApplicationController
  skip_before_action :verify_authenticity_token

  # POST /users or /users.json
  def create
    puts "==========="
    puts "PARAMS: #{params}"
    puts "==========="
    user_params = sanitized_params["user"]
    post_params = sanitized_params["post"]
    puts "USER PARAMS: #{user_params}"
    puts "POST PARAMS: #{post_params}"

    user = User.new(
      email: user_params["email"],
      full_name: user_params["full_name"]
    )
    if user.save
      post = Post.create(
        title: post_params["title"],
        status: post_params["status"].to_i,
        user: user
      )
    end
    if user && post
      render json: {
        user: user,
        post: post
      }
    else
      render json: {
        error: "Error saving user and post."
      }
    end
  end

  def list_posts
    posts = Post.includes(:user)
    render json: {
      posts: posts
    }
  end

  def update_post
    post_id = params[:post_id].to_i
    new_title = params[:title]
    new_status = params[:status]
    post = Post.find_by(post_id)

    post.update(
      title: new_title,
      status: new_status
    )
    render json: {
      message: "Post updated successfully."
    }
  rescue StandardError => e
    render json: {
      error: "Error updating post."
    }
  end


  private
    # Only allow a list of trusted parameters through.
    def sanitized_params
      params.permit(user: [ :email, :full_name ], post: [:title, :status])
    end
end
