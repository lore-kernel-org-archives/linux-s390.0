Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933190;
	b=0AJM85g0P+VGe2l1U1OlLVtqtoEvykiPDXrfKsCdlZ4WHEhfdeolDRDHbwQ/OJhVtFnv
	 dKtg8uP54VYlCuWjbQq8p0+Z6ej+YBcrt3QjHC2QDIh0x4OWcS6VpxBMBElg3FATSfxuz
	 iehdn0gtGi7LtI1KmaWu+D3ZMXrQEhRDAtH2XofOj7hvCU5jtjixKwvjBgH1lnYAUjP2f
	 ACZ9QABBgRWRbZE3dy83fdYTkvwwr8RNG6zqOQD7wR9MFDMQ+QYeCrg2FNTV2+3j1ug69
	 K5U6Roc2tD6sy4Cn7bh3KzYqak1lyt7ULi0PXrQoJDhwg6196M8xPSMlcwhn5nC994A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pVYMOALtuudYt6efw9zgCdJRKn0Lg0n7Vsglsl58lWU=;
	b=xtDJWVZ3dM7ud1vfYJCXz4gtN4Ysw9CZnQmlk8xFsxQbRuaiOBiynwxUNeXTiPkvax/W
	 mA902Z0dL/e1YDD9OHCv1WUjGgzOXLurRTb7vMmiedEG4u0cht+prhXzwY1fcKcnt3BQ5
	 ETw0fdjbl4668HyHWAf+0pCleVq7zNmbfu9smYpLvceSIBQr5qf4maXURqvtUY1j1co45
	 zTLsVwAPHiXN+mdBc8q9fn/b2aj4mM6VrLXWepWKdeLPl3bdRm6X1oABcKHZFGkhKJVEE
	 yGd78KbNe1eZPvRWjnYil5oOMN/X+E8KCzickH1pe8RyQtz7VyjkuvzZJO6WQkP8QcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JNYoqF8K;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B964A606A32E;
	Thu, 10 Dec 2026 20:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B964A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JNYoqF8K
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACAD7p3495374;
	Thu, 10 Dec 2026 20:06:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pVYMOA
	LtuudYt6efw9zgCdJRKn0Lg0n7Vsglsl58lWU=; b=JNYoqF8KkfS6cPQ6NjtG7f
	EDbkKJzh55u8XHAlLKh4syNJ5iFqTZ8VgHRZO6Gi94zR70Rq/65x5Hz5JdV0g00N
	TJtQkRS+sjaw3rBuzpFvs4Z/HImxdpBAAoq8jpr13YMahxPg2bTheGdU5blFurFG
	wCDEbP/PyjAjI/krKGVDz6ZJCpgNuxdPsXbFA8TnK3c0sppvrcE309wWfTHEq6cb
	1DJQ2tO7+UKs6n+xEIu0GCi2XVwNoEnnJGad05L7T/O90Ekp/lWWIHniCTNGwH5T
	/Sl4OZqrEJnkUEsWv0PpQH5BErKajTSvcnje5tofPKDsuF61wI66jM+j1lXqm3eQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uq7c0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 20:06:24 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAK0WPI3523618;
	Thu, 10 Dec 2026 20:06:24 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuuj6g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 20:06:24 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAK6MLO22872652
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 20:06:23 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BFA375805C;
	Thu, 10 Dec 2026 20:06:22 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AE1515805A;
	Thu, 10 Dec 2026 20:06:20 +0000 (GMT)
Received: from [9.87.148.144] (unknown [9.87.148.144])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 20:06:20 +0000 (GMT)
Message-ID: <ee1e946d-9152-479c-ba2c-ffc912864d13@de.ibm.com>
Date: Thu, 10 Dec 2026 21:06:19 +0100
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
Subject: Re: [PATCH v1 2/7] KVM: s390: Prevent removing memslots containing
 prefixes
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-3-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261210165233.277957-3-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfXwNV7P8lq1O7v
 +6Gx1E6hzEzr1G0pspc3aiSdpTw7Slo2/HyeX7nrbV9M2iYFBZARsnQHgJs8bCiA4dPojzSwv6z
 /N3hF3bnzaFjZHDEgl9x2OPiOGchDnZZYdxvRGN48UgD7bHdT3ywPRYPeSMMZX+hmyGvv9qeA0X
 2xBzpht2ap4Khz6suwb9qeQLKqgHcYKZZXG/lgvjViQJvlSDT9325bPFhPZQv/dBwkqiZgkTyTQ
 mePQyOETiCz2dlBotxRnAizuNnz07Z2V1sjVA56/ItK0OIe4BxOctCDehkaR7IwdlXVBEmqIHuv
 of7b/hjQRhs0w6RsOMsLtsiwyDUOXBA3LlEBjTqMARcn7y8TXJxTngPCCfS+fHxt8QESwWKMh4S
 +Bfm0y9OqmRJY+8Eccu8Lo+vrrqIZrw+124tQTEoyGoNOIhqb6zlaqq+l2zIukuTb/+tg+cylDf
 2C0O7N5y7vZ67/mtFBg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1b0640 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=jcr2B43LsvAWF0dqTvsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: n1pXEpq880L0cXSDMmtVTwOod8_bYpWk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX5iN6HgS8Y+l9
 jyD6QNQjQ+o/JkBiYmqhPemxI4KA3IXqt/YK/PzLnD0zvvbp9pXHYD6E8T41voqm51JZPYq9Ekl
 SMz1O84bi+4lVLQf60L34zasSxaPKIM=
X-Proofpoint-ORIG-GUID: n1pXEpq880L0cXSDMmtVTwOod8_bYpWk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100079

Am 10.12.26 um 17:52 schrieb Claudio Imbrenda:
> If a memslot contains the prefix of a vCPU, it should not be removed,
> as the vCPU won't be able to run anymore, and the VM will crash.
> 
> Since most guests will set the prefix only once during the lifetime of
> a vCPU, this check is enough to catch most erroneous attempts at
> removing memslots containing prefixes.
> 
> The check is not perfect, and races are still possible, but extremely
> unlikely. A memslot containing a prefix can only be removed if either
> the guest or userspace do questionable things; any guest crashes or
> hangs in those cases are deserved.
> 
> Fixes: b0c632db637d ("KVM: s390: arch backend for the kvm kernel module")
> Cc: stable@vger.kernel.org # arch/s390/kvm/kvm-s390.c before 7.3
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

could we maybe kick out everything out of SIE here and handle the prefix
validity intercept during sie entry?

