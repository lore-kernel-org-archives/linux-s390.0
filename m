Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000423;
	b=wj3UAqmEdoUB4d1FsyNKN9Bojv4b+PEswtvZKWT5bquapJRbaRy44dvLXbMdZSVCo7eY
	 521ExkMpgqdzIu9vZYMzS+QLvZ5/auVgeEvqceSsJZgeDqa86swZl1Teq3Q5pQZdt+tDT
	 9+4vXXDaMIri5NPF4LR/K0V5ShF+X7PwxSHTy6x+D0mlsClWzEPEXcUL93AB1k3BZKzJ8
	 rhwxMn8qdy1RMbyMkp/mk61EZxPeE7DCVDIEfitqovZFPrhcQQY+lRV6KI7G/i2KoxoRP
	 Cfqro8OrSDxdiTiuYfFQuiNXbjSqpdhCW7gs9NU5tERrD3D3orjLz5foBJLxeORGs/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0GnrjqdVZv6eHefIWPRkldgZg1EbZBoLa6rhM/NhIPE=;
	b=ggNQSUb9yr/PJorMjKr6BSp9B93fDs3AGyKIuE2/rbc9OVgX/UQI9jJZ6ABOfiK6qe5r
	 hr75f4CTiE12yDhtDAkuW+wN5n6aoeQUqU+Rfe1BtetZCPEYqSk6Dun1Nk1V+r6o83lGA
	 6umnT/ciUmVk2/0UrFdT2D0CypjhAteksBdpc809zwcTu+u00eCBEQkRx1vNjNBMZzxwC
	 by0P2fFB7G+VdqDccjnKyOS6d7PH5jRSgpX5m6tzfCrWUxSPPv/sUiyV+4/DoKVvq+M+b
	 TAfSlEKTfZM8K0ltbpOPDNmTAhVexsbrereweoJ2SneFp4K9XX4kujpP3tXPdWQMtKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KhTM1ZV4;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3A0606A335
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 14:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KhTM1ZV4
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90C7x925670
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 14:47:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0Gnrjq
	dVZv6eHefIWPRkldgZg1EbZBoLa6rhM/NhIPE=; b=KhTM1ZV4E6kOau3g9bRrKo
	f71AB4WmloYvLed5u+EQNEkZSEfwa8uxnSggmK02OhM5Dzif/92pltoaOgXt4Z3p
	UUNEAFmBIlRZxUQGozyjU7YuveapqzTdq+eNJIADqMIsQbVjKW4BpIJDIO3p02ls
	HszTuvtoWX+VV1LMMsAPfZfVBAPXZzC2NG0WNca+5eMOP8dpmhXTavf/LVPJy59t
	lfm5PPc2SaDDhoDOxGJG0968+HP6+7JMQ0QCDflWpOheECHTfkvDS9SIpq75yy4K
	5QbO1ZT+wXCBnSnU65X1ubnPIZVy/2q6OijMh4wgdT4guJ93yEq3ZDUJSq5ZgKXw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4fh0u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 14:47:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDwSoj3318946
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 14:47:01 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jg8vb23e4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 14:47:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEkxWl16253482
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:46:59 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0BEFE5803F;
	Fri, 11 Dec 2026 14:46:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6DB3658056;
	Fri, 11 Dec 2026 14:46:56 +0000 (GMT)
Received: from [9.111.170.107] (unknown [9.111.170.107])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:46:56 +0000 (GMT)
Message-ID: <7ac5673a-d17c-4dbd-9ac8-ec70432ce760@linux.ibm.com>
Date: Fri, 11 Dec 2026 15:46:55 +0100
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
Subject: Re: [PATCH 0/4] Introduce dibs peer bus driver, dibs console and dibs
 block device driver
To: Julian Ruess <julianr@linux.ibm.com>, schnelle@linux.ibm.com,
        ts@linux.ibm.com, oberpar@linux.ibm.com, gbayer@linux.ibm.com
Cc: mjrosato@linux.ibm.com, alifm@linux.ibm.com, raspl@linux.ibm.com,
        hca@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        linux390-list@tuxmaker.boeblingen.de.ibm.com,
        linux-s390@vger.kernel.org
References: <20261008-console_server-v1-0-636b11ebf191@linux.ibm.com>
Content-Language: en-US
From: Alexandra Winter <wintera@linux.ibm.com>
In-Reply-To: <20261008-console_server-v1-0-636b11ebf191@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXyiB41/FeFrXI
 AZzOQr5dwx8JlUCDNyESS20yif3DhN645TfefagONUHKRD1OTjYgw77PcJbErfpb6W5VpRh4yxX
 +IpQnK9dFBZrHj9EFHLXmbJX8mxsY6QPVwQeV2VRFhhqof3NRHNfhqeqF8crfGGSKlfqAsdhlAL
 UjRHCYL+codE/VZqAk7djHevrbbhxZJdL6xTSMdmdIjJuOD5Oy52dij7Uw/2Xvq8t986eMfiCqE
 mzWSd6D3+RQSsQBPTgfishG2LTkFn8L8aJkv/NX0sQwCQtChdiVzDj8vCooXbeAWJJHRAPR0XT0
 td4eY5p0muOMghz28hOZde4bT7YPUSpn+qOnW1qvC5puLVgPBWb2vs0uxZNtX6TEkgj1OfOvtX4
 VIWX9+dLML5/MxvkfusNqzJm77cntrHbkGkVy3ir/TZafThrQA9zAw+KxGEokBdHvKq0MDAvMV4
 DTEXPPKbdGHP38X7iIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX00NKwBUQbNGq
 fggWNSpD7dgr3NM1/9KibECOoHIPt8wBLPMly+ws0eWSs4xjuTH0k6jdIhSq4lxjoAEZKhotpqd
 xMGL5jdQtCIlAE6451ECB96vhaHWb5A=
X-Proofpoint-GUID: Zg0QrlUno9zO27gL-fT4vFeddqsaTQnh
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1c0ce6 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=-7S9JJULkj5rL3MrmboA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Zg0QrlUno9zO27gL-fT4vFeddqsaTQnh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057



On 08.10.26 10:08, Julian Ruess wrote:
> Hi all,
> 
> this series is based on net-next.


When this is supposed to go to netdev, you need to prefix it with
[PATCH net-next]. See
 https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#netdev-faq

