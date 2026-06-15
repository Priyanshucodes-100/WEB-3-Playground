// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Structexample{

    //define a struct named 'Person'

    struct Person {

        string name;
        uint256 age;
    }
    Person public myPerson;


    function setPerson(string memory _name, uint256 _age) public {
        myPerson = Person(_name, _age);
    }

    function getPerson()public view returns (string memory, uint256){
        return (myPerson.name, myPerson.age);
    }
}
