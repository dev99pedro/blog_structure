require 'rails_helper'

RSpec.describe "Articles Api", type: :request do

  let(:valid_attributes) do
  { article: { title: "Tênis", name: "Adidas", value: 200 } }
  end


  describe "GET /articles" do
    it "return status 200 ok" do 
      get "/articles"
    
      expect(response).to have_http_status(:ok)
    end
  end

  describe "Post /articles" do
    it "create a article and return status 201 created" do
     post "/articles", params: valid_attributes
     
      # expect(response.body).to include('name1')
      expect(response).to have_http_status(:created)
    end
  end

  describe "PUT /articles/:id" do
    let!(:article) {Article.create(valid_attributes[:article])}

    it "update a article and return status" do
     put "/articles/#{article.id}", params: {article: {name: "Atualizado"}}  

     expect(response).to have_http_status(:ok)
    end
  end
end