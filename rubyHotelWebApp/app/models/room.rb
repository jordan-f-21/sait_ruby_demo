class Room
    attr_reader :id, :hotel
    attr_accessor :party
  
    def initialize(id, hotel)
      @id = id
      @hotel = hotel
      @party = nil
    end
  
    def assign_party(party)
      if party.nil?
        puts "No party provided to assign to Room #{@id}"
        return
      end
  
      if party.has_room
        puts "Party #{party.id} already has a room"
        return
      end
  
      if @party
        puts "Room #{@id} is already occupied"
        return
      end
  
      @party = party
      party.has_room = true
      party.room = self
      party.remove_from_waitlist
      puts "#{party.id}'s party assigned to Room #{@id}"
    end
  
    def remove_party
      if @party
        leaving = @party
        leaving.has_room = false
        leaving.room = nil
        leaving.add_to_waitlist
        puts "Removed Party #{leaving.id} from Room #{@id}"
        @party = nil
      else
        puts "Room #{@id} is already empty"
      end
    end
  end