class FamilyController < ApplicationController

skip_before_action :verify_authenticity_token

  def index
    families = Family.all

    render json: families
  end

  def create
    family = Family.create(
      family_name: params[:family_name],
      family_members: params[:family_members]
    )

    render json: family
  end

  def show
    family = Family.find(params[:id])

    render json: family
  end

  def update
    family = Family.find(params[:id])

    family.update(
      family_name: params[:family_name] || family.family_name,
      family_members: params[:family_members] || family.family_members
    )
  end

  def destroy
    family = Family.find(params[:id])
    family.destroy

    render json: {message: "Family successfully deleted!"}
  end
end
