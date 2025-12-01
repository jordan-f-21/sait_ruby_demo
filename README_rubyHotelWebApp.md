### Setup default rails web server

#### delete existing project to reinitialize
```
rm -rf rubyHotelWebApp
```

#### setup ruby dependencies
```
brew install rbenv ruby-build
```

#### environment configuration
```
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
exec $SHELL
rbenv install 3.3.6
rbenv global 3.3.6
gem install bundler rails
rbenv rehash
```

#### check versions
```
rails --version
ruby --version
```

#### setup new app
```
rails new rubyHotelWebApp
```

#### install related gems
```
cd rubyHotelWebApp
```

#### start rails server
```
rails s
```