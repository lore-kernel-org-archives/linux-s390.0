Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825632;
	b=PxwHzbaTNZIzMSYLLx9EYI4P7132Y1PatREKaC9pxrHAK+kmY5O/+QTqLjjhlTOnZClO
	 rIMn0foJMljQI/xtBSKn9mZU5ts2TXmryGUJPRQCpW+gt6Lb96/vvumqboWD0ZID/fO2K
	 b+bYo2rhEvyJInIfA8J3XpzVJOShuDClB/GRLzmeTv+kEkr2FgbBWOmaWOEyN4DowAiLH
	 wQzBzNhTrs8upSJ5IJ49Pfn6dlKzUqsr8KeMxny/T7SWVCwmY5zbnOGXbSU0fruubeIqV
	 3n4e9PnUgJSs6Cb4GmVodsnqVjDpZttpMJGhBKaBq0ZWoMCRlHQfQQpDlQYamUbopzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S9PDjO7UTcFB+7g3JwPBGwLGEzsuDtK01+OLOg6xy14=;
	b=Y1bazEOuf/rKxAm7oDhcpvM17SGw9qwN7G0Mkwe/c6w7u+33RB1pfmg1U9EmyrJ8I0RW
	 eeKzeEFoRDxaOAq5/KOVp1U5dtA6WTPuqtL3KL4ltGmH4/5nHVyGvmqV9FsCyRkRnAJav
	 3lnTxa74JdKX6oo8O4/CxabVsofb/xPR8imhqesbmS4POuakchmi6rTXhs4KaGHCkpWtF
	 7K1+sVSGdolGXLjj74WZ3Wb0aBzaA7/YlQUqf0xhJXHG7rsHlg1du7hy/TqSxtEPa5B0e
	 rIbR7FB3oDKZ/IXMaNQ5a3LPZmlUoo9IwNK4W68BTbIaMuTcB3LDsMgLAIzSfxDQtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GT8qJMKa;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EC8606A32D;
	Wed,  9 Dec 2026 14:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EC8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GT8qJMKa
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUA2Z3502854;
	Wed, 9 Dec 2026 14:13:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=S9PDjO
	7UTcFB+7g3JwPBGwLGEzsuDtK01+OLOg6xy14=; b=GT8qJMKavqwDy5Dt4IIvrs
	0b3C27Vs9s3343agMwIWb3yyFbhmkzV2KpEwadqnkne7D1Mr5pXHDgwq43+o4o1a
	TGt2n53Ndpg8OXrNFgXRh1gtW1BlfSqRjFIjx9YQNtD9jWTzG94hUCoOtdPqLIBQ
	813uvfXLEEJjp1BCV0GDqg9YBLooGORXS77AOq1GAFzxLLGM3j3HepvbBKjZ8+8h
	LG0s19sx1MTJ3L4/liGtZcjPwFxFoR+NXMIFcjfNEsJKy756IDm5rmJQ/glwxon7
	U1KeCrEgi9arw4nkV3FlCMfr3nBGQlpBZZfyos3b+loJ4B+y/xSAtk1p7ejPAqng
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4401n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:13:44 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYEe21413493;
	Wed, 9 Dec 2026 14:13:43 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6n40v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:13:43 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EDgp731785586
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:13:42 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4AF2B5805C;
	Wed,  9 Dec 2026 14:13:42 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5A6058060;
	Wed,  9 Dec 2026 14:13:36 +0000 (GMT)
Received: from [9.43.46.123] (unknown [9.43.46.123])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:13:36 +0000 (GMT)
Message-ID: <859f6817-c7a5-414c-a394-62829c6666bc@linux.ibm.com>
Date: Wed, 9 Dec 2026 19:43:34 +0530
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets
 receive path with the socket lock
To: hexlabsecurity@proton.me, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>,
        Alexandra Winter <wintera@linux.ibm.com>,
        Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org,
        Simon Horman <horms@kernel.org>,
        Thorsten Winkler <twinkler@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX8YVFoTOzuDZd
 Jey5Zdn5tSJIKWuviJ2Wje2gKu2eOyY+dDuQwTo4bVeV7NzCa1qn3w9FYJYns0u97FUGgMfU2ev
 fUk8d0oBzqpPpMlOuQCS5rkmOKSWG+eYa01CAbwtM4rbRk4mJV/w71AvhMpXqLdUYCGXX0JTHqO
 1vPzsx0vkOxYz1vBtFG467oKSvb/iA5qNTCVWb5sFd2Nmpesl5k+LTtzKM2I3+OpDNrqBS1CXVb
 XLg/Fa+lDNTj6kTBCOtt5YgGxjwUZAGlededdvlMldpy27gb/fDHOpEByYbAZXtIFZDDv279JOU
 Xmj0p44QQd6I4ut7OwQQijdxxOwBtgURcB5LXrtrVy72BIIx3anXv7KG9Q9kCFdrQQrToAXxhDU
 QyNWWAYDdue/WTq7j4oOZD7Bp1YkgOMI4nlqnMC9A0ysnIWfbx2iXB9i80Y+tTH45bzfxeo8+uA
 ClyezuIkDd0haF50vog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX7+rv1JQNCNmt
 NpTKPaDDYfIMMBevzFJ9KtNDQ0Rx8cwT9x2iid4N3ufrL8P4CfHBD2YVEE1RfWzffgEn6H3VJVg
 ajbUrJZsnA1qlt4Ep+ZA+eedzugeQAM=
X-Proofpoint-GUID: XrZ6d-9IlZw8aHTwZGAbQID0b55vmDZm
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b196218 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=1gQo0FaZ0Gw1GTdVv2MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: D7Q8whabmJOryjhF5xi-M2pT6WMGZT-9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052

Hi Bryam,

Here are the v5 results. I ran them on two setups: one z/VM guest with
two HiperSockets devices, and two LPARs with one HiperSockets device
on each. On both setups I built two kernels from the same tree, one with
the series and one without. The z/VM numbers first, net-next on the
left (7.4.0-rc6+ base, KCSAN build, 300 s per scenario):

   scenario          net-next                v5

   sk_shutdown       3123 misses / 34194     0 / 68045
   shut_rd           62 / 354                0 / 243
   recvrecv          10563 backwards         0, 4 Mi words
                     in 4 Mi words
   rxclose           36 wrong EOF / 1111     0 / 1424
   fin_wake          ENOTCONN in             EOF in all 56443,
                     56909 of 56909          worst wakeup 23 ms
                                             (limit 200 ms)

1/10, both directions. This agrees with what Alexandra tested in her
reply. On v5 the setsockopt() is refused while the SYN is still out,
and that is the fix working - my reproducer counts those cycles
separately from the ones where the SYN|ACK came first:

   msglimit_rcvbuf   472 -EFAULT / 535       0, option refused in
                     with the option         128 of 130 cycles
                     accepted
   msglimit_raise    85 of 134 left the      0, refused in 240 of 246
                     peer without credit

3/10:

   sendpipe          125 of 125 parked       prompt -EPIPE,
                     sends waited out the    595 of 595 cycles
                     full send timeout

On the LPARs the picture is the same: sk_shutdown 0 in 44592, shut_rd
0 in 59779, recvrecv 0 backwards in 4 Mi words, rxclose 317 cycles
with 0 lost tails and 0 wrong terminations, fin_wake 37298 cycles all
EOF, msglimit_rcvbuf refused in 123 of 130, msglimit_raise refused in
1322, sendpipe 580 cycles with 0 misses.

KASAN, on both kernels: no report from any scenario.

KCSAN: on net-next the run leaves 85 reports under sk_shutdown alone.
With the series, the pairs the series touches are all gone. The only
af_iucv pair left is __iucv_sock_close against afiucv_hs_rcv on
hs_dev, which 1/2 of the two fixes posted on 28 Oct covers, as your
cover letter says.

On your ask, the connect() to a user ID that does not exist: the
device does report it. In 12 of 12 cycles, across two builds, the
option was accepted again just after the connect() timed out. With
1/10 in the tree that can only mean 10/10 forgot the SYN. The same
socket then connected again within 2 ms once the peer was back, with
one child at the listener and one byte each way. The first connect()
takes its whole timeout, as your notes say. So 10/10 does fire on
real hardware, and the retry it gives back works.

For the series:

Tested-by: Hidayath Khan <hidayath@linux.ibm.com>

Thanks,
Hidayath
