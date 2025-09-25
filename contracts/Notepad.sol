// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// Her bir notu temsil eden bir yapı
struct Note {
    string content;
    uint256 timestamp;
}

// Sözleşme: Blockchain üzerinde kalıcı bir not defteri
contract Notepad {
    // Her kullanıcı için bir not listesi tutan bir mapping
    mapping(address => Note[]) public userNotes;

    // Yeni bir not oluşturma fonksiyonu
    function createNote(string memory _content) public {
        userNotes[msg.sender].push(
            Note({content: _content, timestamp: block.timestamp})
        );
    }

    // Bir kullanıcının tüm notlarını getiren fonksiyon
    function getNotes() public view returns (Note[] memory) {
        return userNotes[msg.sender];
    }
}
