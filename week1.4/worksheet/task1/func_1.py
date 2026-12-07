
def calculate_mean(lst_value): 
    ''' 
    Calculate and return the mean of a non-empty list of numbers.
    ''' 

    sum = 0 
    num_of_value = len(lst_value) 
    for value in lst_value: 
      sum = sum + value 
    return sum/num_of_value 