Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891588;
	b=NNYp/giNEuJgXLk0TJ+oVN9Lwnmx4SuOal3YQvcHPGdiMmHutkgkXrTgl0g4r9Zqde+z
	 bkKqrhLnBFeyimkanoxQcMwcs2OnCD1YAYlMscHoTM3gmRbSFiZgxunmYhB6aViIucIND
	 Y9EzRKEbCk5JMvzWXmc7iX96pKIvTtiu3Dhr/D9e+mp/d1lbqch4UTG6/Cu+mN/wFC/sq
	 vl0zqRuB+Ifv1hCV/Sc2eLeVFElqy9HR5PvDruIYHlZyhuius3l66Mt8R62XIizNlZD1A
	 7iYLnFdCM4ri7UHhJxXHnvgk6BBS1WKim3fHQ84i3pKWn4uj1y1SwusfXGYj14kJMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891588;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Uuup29uwpKxzDrWSAIGIZ7xposz0SHOJhYWFm/4k4c=;
	b=F4RVtvjeBgYv/VMCzbmiy53ZklQXPCu461vmd606h/PUltQuai9XvnjCnR/RpWpkVbjQ
	 CsANUQAFFoFRJwYox3zpDExQPv7JVbhqq0mgGlAT5wWRsqH1qWH/pA/G0SXUxcj642prc
	 yofcQfvRwzmwi1+0rSu267esoymWi2xuTovMoxhMlM8hLsrmP0BtQulQ16q718edGt2Ve
	 dCH9C+W8B0U8ws/rg+HWJf5lX0YYR1v7kCGFQNXDlhVpX4Fh9tuZb/v9mYijkCXQfnHAt
	 SW1AdkxJH28vYd1SPhFBv0F2e9yHvh1y6wERq77qNkZ6eBt0k9HF2qxxxHOvD1MIb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WF5V1Cc9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13D0606A31D;
	Thu, 10 Dec 2026 08:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WF5V1Cc9
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ooNE088765;
	Thu, 10 Dec 2026 08:33:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/Uuup2
	9uwpKxzDrWSAIGIZ7xposz0SHOJhYWFm/4k4c=; b=WF5V1Cc9mm7xBVOqELwA2M
	XUN83WtlikEdNS/QxslHjP0f8mA4VSfhtYgiUqUKsp6yCD4TG8zMRBXvRz0eImik
	g7XhDFfnqZMPQynHqSwNy2BkEYEUEF4xLOP21ubhi/TKaPB2V9fTH9VZImRV83Ul
	igRKInk6p9rG1S1nXiBoXbhgvBk1NFY5oph8U8Xan6/Ffwm4hdEJhjQRWZXKFoJR
	TDWHGkoUed216nEA9dWRXfHqy21gRz23cYmGQzivmpJ4MgyMMQER6xKLnlrwDC3I
	WPiEmHbvMu0+BUdLyq+U1cYCXfdBiWZofyoBH6TkcyVs06wV62R3uJccwjZhbH8w
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43gb83-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:33:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA78VmD3210557;
	Thu, 10 Dec 2026 08:32:59 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288xh6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:32:59 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA8Ww8q59572484
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 08:32:58 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0865458066;
	Thu, 10 Dec 2026 08:32:58 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F8395804B;
	Thu, 10 Dec 2026 08:32:55 +0000 (GMT)
Received: from [9.111.139.19] (unknown [9.111.139.19])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 08:32:54 +0000 (GMT)
Message-ID: <572c7b2f-bed3-4391-aef5-ddbc9889340e@linux.ibm.com>
Date: Thu, 10 Dec 2026 09:32:54 +0100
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
To: Hidayath Khan <hidayath@linux.ibm.com>, hexlabsecurity@proton.me,
        Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>,
        Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org,
        Simon Horman <horms@kernel.org>,
        Thorsten Winkler <twinkler@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
 <ac73a755-45d0-4ad7-aff4-936aa730511b@linux.ibm.com>
Content-Language: en-US
From: Alexandra Winter <wintera@linux.ibm.com>
In-Reply-To: <ac73a755-45d0-4ad7-aff4-936aa730511b@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX6cz7/SgEGNey
 Ag46VcFd79dMVRICPuURLpFOt2PJNAMWNeZuQxXLfFCNDw5BJ2YErwtjqarPtjrsFCM7XDzV/RR
 MMknKm9MyHzmJoMiwjgpQdo8gBJUxfgfrWhEPtNlYE6E6qsuPkbIPma8IdcwIt+P3dk4AbwiRI6
 OPY8kfc8sLuVecRAW2X9+b1PIrrnmpxNy7cQ521SqLdy/EkcRtxcG6Y0URwNE57Veq26URRUq4K
 1rXSNbTbUEpmUxtbkiWT5o3qYjNqGIYDnjD237wjuE4M8GXnetObwe2Pz+fivtMAdEaYdzpLBsp
 O51ZA1xq/UlZctApeBOzd8akfuyKNbp3eA1VcvDThlosXwY/GRQkzbMJgVy23dYF1t8qDRAwkJk
 c330h2AUU/TJP1lBak798Zmh9uT5u1+KMwFeySgC64I9V0Djk0ltItFNOJhDhPlopZT3BDsNBNm
 gpOdjbDCclvUPbmqN4Q==
X-Proofpoint-GUID: 3R_NWwKEZFddVBKmopLNMKqIqb-Z5H9b
X-Proofpoint-ORIG-GUID: OejMM861RmFE3pooAKf3WTbBBPwWclZ5
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a63bc cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=PYPvpJp-7hrQc9pQnEIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX0p6zXrRfaOHw
 USb+47KOgFlvUO3+SlqpDVFA75rJzKFVv2VzMRoTQhqomr10RGlZ63uUfGqJ2qjCcVJxC3ViUbk
 lpKgFmjleQXrjdoxZe7ksAPpc5kKEFg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033



On 04.12.26 12:05, Hidayath Khan wrote:
> One question on 1/10, for you and Alexandra. A SYN lost with no device
> report leaves a socket that cannot connect again, and af_iucv(7) tells
> applications
> to retry after -EAGAIN. Should a connect() that times out clear syn_sent?


Just to follow up the loose ends: You and Bryam question is discussed in
the 10/10 discussion. I think it is ok as it is for now.
It may not be the best way to report this error to the application, but
there are more urgent issues. Let's focus on the races.
