class WelcomeController < ApplicationController   # Definicija kontrolera koji nasljeđuje ApplicationController
  def index                                       # Definicija index akcije (metode) koja se poziva na root stranici
    if user_signed_in?                            # Provjera: je li korisnik trenutačno prijavljen (Devise helper)
      redirect_to dashboard_path                  # Ako je prijavljen → preusmjeri ga na dashboard
    else                                          # Inače (korisnik NIJE prijavljen)
      render :index                               # Prikaži index view (početna / welcome stranica)
    end                                           # Kraj if uvjeta
  end                                             # Kraj index metode
end                                               # Kraj definicije kontrolera
