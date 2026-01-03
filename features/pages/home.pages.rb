class HomePage < SitePrism::Page
    element :username, :xpath,"//h3[contains(@class, 'profile-card-name')]"
    element :navBarHome, :xpath, "//span[@title='Início']"
    element :myicon, :xpath, "//span[normalize-space()='Eu']" 

    def checkLoginSuccessful
        expect(username.text).to eql "Murilo Silva Ferreira"
        expect(navBarHome.text).to eql "Início"
        expect(myicon.text).to eql "Eu"
    end
end 