Dado('que o usuario queira logar') do
    login.load
   
end
Quando('ele digitar as credenciais validas') do
     login.user_login(CREDENTIAL[:user][:email], CREDENTIAL[:user][:password])
end

Entao('deve acessar o site com sucesso') do
    home.checkLoginSuccessful
end