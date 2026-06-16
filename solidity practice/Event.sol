// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract Event {
    //Event declaration
    //Up to 3 parameters can be indexed
    //Indexed parameters helps you filter the logs by the indexed parameter

    event log (address indexed sender, string message);
    event anotherlog();

    function test()public{

        emit log(msg.sender, "HEY!");
        emit log(msg.sender, "YOU ARE WELCOME");
        emit anotherlog();
    }
}

// | State Variable            | Event                            |
// | ------------------------- | -------------------------------- |
// | Stores data permanently   | Stores logs                      |
// | Can be read by contract   | Cannot be read by contract later |
// | Expensive                 | Cheaper                          |
// | Used for application data | Used for notifications/history   |

// event = log/notification.
// emit = trigger the event.
// Used for tracking important actions.
// Cheaper than storing data.
// Frontends and block explorers can listen to events.
// indexed helps in searching/filtering logs.