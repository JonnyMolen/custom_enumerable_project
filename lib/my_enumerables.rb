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
    while index < self.length
      unless yield self[index]
        return false
      end
      index += 1
    end
    return true
  end

  # my_any
  def my_any?
    index = 0
    while index < self.length
      if yield self[index]
        return true
      end
      index += 1
    end
    return false
  end

  #my_none
  def my_none?
    index = 0
    while index < self.length
      if yield self[index]
        return false
      end
      index += 1
    end
    return true
  end

  #my_count
  def my_count
    return self.length unless block_given?
    counted_items = 0
    index = 0
    while index < self.length
      if yield self[index]
        counted_items += 1
      end
      index += 1
    end
    counted_items
  end

  #my_inject
  def my_inject(initial_value)
    total = initial_value
    index = 0
    while index < self.length
      total = yield(total, self[index])
      index += 1
    end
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
