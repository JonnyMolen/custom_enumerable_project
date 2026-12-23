module Enumerable
  # Your code goes here
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?

    index = 0
    while index < self.length
      yield self[index], index
      index += 1
    end
    self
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
