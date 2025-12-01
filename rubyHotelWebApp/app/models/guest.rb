class Guest
    attr_reader :name, :party
  
    def initialize(name, party = nil)
      @name = name
      @party = nil
      attach_to_party(party) if party
      puts "Guest added: #{@name}"
    end
  
    # Attach this guest to a Party instance (if not already attached)
    def attach_to_party(party)
      return unless party
      @party = party
      party.add_guest(self)
    end
  
    def to_s
      @name
    end
  end