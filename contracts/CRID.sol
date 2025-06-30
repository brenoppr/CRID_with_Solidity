// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CRID {
    address public owner;
    uint256 public nextId;

    struct Registration {
        uint256 id;
        address student;
        string courseCode;
        string courseName;
        uint8 credits;
        bool exists;
    }

    mapping(uint256 => Registration) public registrations;
    mapping(address => uint256[]) public studentRegistrations;

    event Registrado(uint256 indexed id, address indexed student, string courseCode, string courseName, uint8 credits);
    event Cancelado(uint256 indexed id, address indexed student);

    modifier onlyOwner() {
        require(msg.sender == owner, "N\u00E3o \u00E9 o propriet\u00E1rio");
        _;
    }

    constructor() {
        owner = msg.sender;
        nextId = 1;
    }

    function register(string calldata courseCode, string calldata courseName, uint8 credits) external {
        uint256 id = nextId++;
        registrations[id] = Registration(id, msg.sender, courseCode, courseName, credits, true);
        studentRegistrations[msg.sender].push(id);
        emit Registrado(id, msg.sender, courseCode, courseName, credits);
    }

    function deregister(uint256 id) external {
        Registration storage reg = registrations[id];
        require(reg.exists, "Registro n\u00E3o existe");
        require(reg.student == msg.sender, "N\u00E3o \u00E9 o estudante");

        // remove from studentRegistrations
        uint256[] storage regs = studentRegistrations[msg.sender];
        for (uint i = 0; i < regs.length; i++) {
            if (regs[i] == id) {
                regs[i] = regs[regs.length - 1];
                regs.pop();
                break;
            }
        }

        delete registrations[id];
        emit Cancelado(id, msg.sender);
    }

    function getRegistrations(address student) external view returns (Registration[] memory) {
        uint256[] storage regs = studentRegistrations[student];
        Registration[] memory result = new Registration[](regs.length);
        for (uint i = 0; i < regs.length; i++) {
            result[i] = registrations[regs[i]];
        }
        return result;
    }
}
