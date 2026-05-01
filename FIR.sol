pragma solidity >= 0.8.11 <= 0.8.11;
pragma experimental ABIEncoderV2;
//Fir solidity code
contract FIR {

    uint public firCount = 0; 
    mapping(uint => fir) public firList; 
     struct fir
     {
       string fir_id;
       string officer_name;
       string reported_crime;
       string crime_details;
       string evidence_details;
       string crime_area;
       string witness_name;
       string witness_contact;
       string crime_date;       
     }
 
   // events 
   event firCreated(uint indexed _firId);

  
   //function  to save fir details
   function createFir(string memory fid, string memory oname, string memory crime, string memory cd, string memory ed, string memory ca, string memory wn, string memory wc, string memory crime_dd) public {
      firList[firCount] = fir(fid, oname, crime, cd, ed, ca, wn, wc, crime_dd);
      emit firCreated(firCount);
      firCount++;
    }

     //get fir count
    function getFirCount()  public view returns (uint) {
          return  firCount;
    }

    function getFirid(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.fir_id;
    }

    function getOfficername(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.officer_name;
    }      

    function getReportedcrime(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.reported_crime;
    }

    function getCrimedetails(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.crime_details;
    }     
   
    function getEvidencedetails(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.evidence_details;
    }

    function getCrimearea(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.crime_area;
    }

    function getWitnessname(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.witness_name;
    }

    function getCrimedate(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.crime_date;
    }

    function getWitnesscontact(uint i) public view returns (string memory) {
        fir memory chq = firList[i];
	return chq.witness_contact;
    }
           
    uint public userCount = 0; 
    mapping(uint => user) public usersList; 
     struct user
     {
       string username;
       string password;
       string phone;
       string email;
       string station_address;
       string officer_type;
     }
 
   // events
 
   event userCreated(uint indexed _userId);
 
  function createUser(string memory _username, string memory _password, string memory _phone, string memory em, string memory sa, string memory otype) public {
      usersList[userCount] = user(_username, _password, _phone, em, sa, otype);
      emit userCreated(userCount);
      userCount++;
    }

    
     //get user count
    function getUserCount()  public view returns (uint) {
          return  userCount;
    }

    function getUsername(uint i) public view returns (string memory) {
        user memory usr = usersList[i];
	return usr.username;
    }

    function getPassword(uint i) public view returns (string memory) {
        user memory usr = usersList[i];
	return usr.password;
    }

    function getPhone(uint i) public view returns (string memory) {
        user memory usr = usersList[i];
	return usr.phone;
    }

    function getEmail(uint i) public view returns (string memory) {
        user memory usr = usersList[i];
	return usr.email;
    }

    function getStationaddress(uint i) public view returns (string memory) {
        user memory usr = usersList[i];
	return usr.station_address;
    }

    function getOfficerType(uint i) public view returns (string memory) {
        user memory usr = usersList[i];
	return usr.officer_type;
    }
}