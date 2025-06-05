class PersonController < ApplicationController
  def index
    people = Person.all

    render json: people
  end

  def create
    person = Person.create(
      name: params[:name],
      age: params[:age],
      family_id: params[:family_id]
    )

    render json: person
  end

  def show
    person = Person.find(params[:id])

    render json: person
  end
end
