class Party
    attr_reader :id, :guests
    attr_accessor :has_room, :room
  
    @@parties = []
    @@parties_without_room = []
  
    def initialize(id)
      @id = id
      @guests = []
      @has_room = false
      @room = nil
  
      @@parties << self
      @@parties_without_room << self
      puts "New party created with id: #{@id}"
    end
  
    def add_guest(guest)
      return if guest.nil?
      unless @guests.include?(guest)
        @guests << guest
      end
    end
  
    def size
      @guests.size
    end
  
    def list_guests
      puts "Guests for Party #{@id}:"
      if @guests.empty?
        puts "- (no guests)"
      else
        @guests.each do |g|
          puts "- #{g.name}"
        end
      end
    end
  
    # Waitlist helpers
    def remove_from_waitlist
      @@parties_without_room.delete(self)
    end
  
    def add_to_waitlist
      @@parties_without_room << self unless @@parties_without_room.include?(self)
    end
  
    # Class-level accessors
    def self.parties_without_room
      @@parties_without_room
    end
  
    def self.all_parties
      @@parties
    end
  end