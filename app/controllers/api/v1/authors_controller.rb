module Api
  module V1
    class AuthorsController < ApplicationController
      def index
        render json: Author.all, include: :books
      end

      def show
        author = Author.find(params[:id])
        render json: author, include: :books
      end

      def create
        author = Author.new(author_params)
        if author.save
          render json: author, status: :created
        else
          render json: author.errors, status: :unprocessable_entity
        end
      end

      def update
        author = Author.find(params[:id])
        if author.update(author_params)
          render json: author
        else
          render json: author.errors, status: :unprocessable_entity
        end
      end

      def destroy
        author = Author.find(params[:id])
        author.destroy
        head :no_content
      end

      private

      def author_params
        params.require(:author).permit(:name, :email)
      end
    end
  end
end
