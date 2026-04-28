package com.plataformawebtthh;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.persistence.autoconfigure.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(basePackages = {
 "com.plataformawebtthh",
 "com.plataformawebtthh.common",
 "com.plataformawebtthh.common.modelos.jpa"
})
@EntityScan(basePackages = "com.plataformawebtthh")
@EnableJpaRepositories(basePackages = "com.plataformawebtthh")
public class UserServiceApplication {

	public static void main(String[] args) {
		SpringApplication.run(UserServiceApplication.class, args);
	}

}
