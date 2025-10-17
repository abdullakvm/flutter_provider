step 1  = add provider package from pub.dev
step 2  = create controller class with changenotifier
step 3  = configure your controller class in main.dart  
        (single - changenotifierprovider , multiple - Multiprovider)
step 4  = restart app
        in provider function access using context.read 
        variable access using context.watch
step 5  = create state variable
step 6  = crate a provider object using context.watch to watch the state changes   
step 7  = create function for updating the state and call notifylistener   
step 8  = create object for call the function using context.read  
step 9  = we can use consumer insted of context.watch when we want to update particular widget 
          state not entaire build class