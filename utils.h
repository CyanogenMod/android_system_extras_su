/*
** Copyright 2012, The CyanogenMod Project
**
** Licensed under the Apache License, Version 2.0 (the "License");
** you may not use this file except in compliance with the License.
** You may obtain a copy of the License at
**
**     http://www.apache.org/licenses/LICENSE-2.0
**
** Unless required by applicable law or agreed to in writing, software
** distributed under the License is distributed on an "AS IS" BASIS,
** WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
** See the License for the specific language governing permissions and
** limitations under the License.
*/

#ifndef _UTILS_H_
#define _UTILS_H_

#ifndef PROPERTY_VALUE_MAX
#define PROPERTY_VALUE_MAX  92
#endif

/* Constants for the atty bitfield */
#define ATTY_IN     1
#define ATTY_OUT    2
#define ATTY_ERR    4

/* reads a file, making sure it is terminated with \n \0 */
char* read_file(const char *fn);

int get_property(const char *data, char *found, const char *searchkey,
                        const char *not_found);
int check_property(const char *data, const char *prefix);

int recv_fd(int sockfd);

void send_fd(int sockfd, int fd);

int read_int(int fd);

void write_int(int fd, int val);

char* read_string(int fd);

char* read_string(int fd);

void write_string(int fd, char* val);
#endif
