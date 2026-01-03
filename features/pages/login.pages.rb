class LoginPage < SitePrism::Page

   set_url '/login/pt'
    
    element :emailField, :id, "username"
    element :passwordField, :id, "password"
    element :loginButton, :xpath, '//*[@id="organic-div"]/form/div[4]/button'

    def user_login(email, password)
        emailField.set (email)
        passwordField.set (password)
        loginButton.click
    end
end
