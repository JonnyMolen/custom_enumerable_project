module Enumerable
  # Your code goes here
  # Each_With_Index
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?
    index = 0
    while index < self.length
      yield self[index], index
      index += 1
    end
    self
  end

  # My_Select
  def my_select
    return to_enum(:my_select) unless block_given?
    #creates array of selected items
    selected_items = []
    index = 0
    #goes through array
    while index < self.length
      #if yielding one item spot, add it to selected_items
      if yield self[index]
        selected_items << self[index]
      end
      index += 1
    end
    selected_items
  end

  # My_Map
  def my_map
    return to_enum(:my_map) unless block_given?
    #creates array of mapped items
    mapped_items = []
    index = 0
    #goes through array
    while index < self.length
      #grabs the item and sends it to the block, mapped_items
      mapped_items << yield(self[index])
      index += 1
    end
    mapped_items
  end

  # my_all
  def my_all?
    index = 0
    # goes through each item in the array
    while index < self.length
      #block does not have all the items so it returns false
      unless yield self[index]
        return false
      end
      index += 1
    end
    #block returns true if all items
    return true
  end

  # my_any
  def my_any?
    index = 0
    #goes through each item in the array
    while index < self.length
      #block if there is at least one item, it returns true
      if yield self[index]
        return true
      end
      index += 1
    end
    #block returns false if no items are there
    return false
  end

  #my_none
  def my_none?
    index = 0
    #loops through each item
    while index < self.length
      #if there are any items, return false
      if yield self[index]
        return false
      end
      index += 1
    end
    #if there are no items, return true
    return true
  end

  #my_count
  def my_count
    #no block? return how many items there are
    return self.length unless block_given?
    #keeps track of items counted
    counted_items = 0
    index = 0
    #loops through the array
    while index < self.length
      #if block says yes, add teh item
      if yield self[index]
        counted_items += 1
      end
      index += 1
    end
    #return the counted_items amount
    counted_items
  end

  #my_inject
  def my_inject(initial_value)
    # running total starts at the value we were given
    total = initial_value
    index = 0
    # goes through each item in the array
    while index < self.length
      # sends the total and the item to the block, the answer becomes the new total
      total = yield(total, self[index])
      index += 1
    end
    # returns the final total
    total
  end

end


# You will first have to define my_each
# on the Array class. Methods defined in
# your enumerable module will have access
# to this method
class Array
  # Define my_each here
  def my_each
    #return enumerator unless a block is given
    return to_enum(:my_each) unless block_given?
    #sets index at 0
    index = 0
    #loop through each item in array
    while index < self.length
      yield self[index]
      index += 1
    end
    self
  end
end
