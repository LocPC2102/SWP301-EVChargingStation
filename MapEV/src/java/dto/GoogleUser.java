    package dto;

    import java.util.Date;

    public class GoogleUser {
        private Long id;
        private String googleId;
        private String email;
        private String name;
        private String picture;
        private Date loginTime;

        // Constructor
        public GoogleUser() {}

        public GoogleUser(String googleId, String email, String name, String picture) {
            this.googleId = googleId;
            this.email = email;
            this.name = name;
            this.picture = picture;
        }

        // Getters and Setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getGoogleId() { return googleId; }
        public void setGoogleId(String googleId) { this.googleId = googleId; }

        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }

        public String getName() { return name; }
        public void setName(String name) { this.name = name; }

        public String getPicture() { return picture; }
        public void setPicture(String picture) { this.picture = picture; }

        public Date getLoginTime() { return loginTime; }
        public void setLoginTime(Date loginTime) { this.loginTime = loginTime; }
    }