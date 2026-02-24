package TestRunner;

import com.intuit.karate.junit5.Karate;

public class SampleTest {
	
	
	
		@Karate.Test
		/* Karate test() {
	    return Karate.run("features").relativeTo(getClass());
	}*/
   Karate test() {
		
       // return Karate.run("classpath:features/Test.feature");
        //return Karate.run("classpath:features/Json.feature");
        //return Karate.run("classpath:features/usermanagement.feature");
        //return Karate.run("classpath:mobileAPI/DiscoverPost.feature");
        //return Karate.run("classpath:mobileAPI/ResentOTP.feature");
		//return Karate.run("classpath:valorapi/sale.feature");
		//return Karate.run("classpath:valorapi/addcustomer.feature");
       //return Karate.run("classpath:pospackage/packagecallget.feature");
       return Karate.run("classpath:pospackage/epiparam.feature");
        //return Karate.run("classpath:features/DBUtils.feature");
		
		    //return Karate.run("classpath:valorapi").tags("@addcustomer");
		
        
}
	
}
