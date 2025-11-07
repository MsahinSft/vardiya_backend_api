# Dosya yolu: app/controllers/api/v1/shifts_controller.rb

# Modül isimlerini ekliyoruz
module Api
  module V1
    
    # 'class ShiftsController' satırı artık bu modüllerin içinde
    class ShiftsController < ApplicationController
      before_action :set_shift, only: %i[ show update destroy ]

      # GET /api/v1/shifts
      def index
        @shifts = Shift.all
        render json: @shifts
      end

      # GET /api/v1/shifts/1
      def show
        render json: @shift
      end

      # POST /api/v1/shifts
      def create
        @shift = Shift.new(shift_params)

        if @shift.save
          # DİKKAT: 'location' parametresini yeni rotaya (api_v1_shift_url) göre güncelledik.
          # Bu, Postman'de '201 Created' başlığında doğru 'Location' linkini verir.
          render json: @shift, status: :created, location: api_v1_shift_url(@shift)
        else
          render json: @shift.errors, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /api/v1/shifts/1
      def update
        if @shift.update(shift_params)
          render json: @shift
        else
          render json: @shift.errors, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/shifts/1
      def destroy
        @shift.destroy!
        
        # Başarılı silme sonrası '204 No Content' (içerik yok) 
        # döndürmek iyi bir API pratiğidir.
        head :no_content
      end

      private
        # Use callbacks to share common setup or constraints between actions.
        def set_shift
          @shift = Shift.find(params[:id])
        end

        # Only allow a list of trusted parameters through.
        def shift_params
          params.require(:shift).permit(:name, :start_time, :end_time)
        end
    end
    
  end # V1 modülünün sonu
end # Api modülünün sonu