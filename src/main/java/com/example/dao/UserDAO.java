package com.example.dao;

import com.example.dto.UserDTO;
import java.util.List;

/**
 * DAO Interface for User database operations.
 *
 * Defines WHAT operations are available (save, find, update, delete).
 * The actual SQL implementation lives in UserDAOImpl.
 *
 * The Service layer depends on this interface — if we ever switch databases
 * or ORMs, only the implementation needs to change.
 */
public interface UserDAO {

    // INSERT a new user and return it with the generated ID
    UserDTO save(UserDTO user);

    // SELECT all users
    List<UserDTO> findAll();

    // SELECT one user by ID (returns null if not found)
    UserDTO findById(Long id);

    // SELECT one user by username (returns null if not found)
    UserDTO findByUsername(String username);

    // SELECT one user by email (returns null if not found)
    UserDTO findByEmail(String email);

    // UPDATE a user's information (returns null if not found)
    UserDTO update(Long id, UserDTO user);

    // DELETE a user by ID (returns true if deleted, false if not found)
    boolean delete(Long id);
}
