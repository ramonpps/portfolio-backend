module Api
  module V1
    class ProfileController < ApplicationController
      def show
        profile = Profile.instance
        current_locale = params[:locale] || 'pt'
        
        # Busca os grupos ordenados
        skill_groups = SkillGroup.order(:display_order)

        render json: {
          bio: profile.translated_bio(current_locale),
          skills: skill_groups.map do |sg|
            {
              title: sg.translated_title(current_locale),
              icon: sg.icon_name,
              items: sg.skill_list
            }
          end
        }
      end
    end
  end
end