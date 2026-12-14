Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238967;
	b=ivUSbDfarPWl+mx0M5cTutrLVshJPo53CIy0Y+d6nB29kSJ/jxjDw2SYfxahM0ui2Z20
	 j/DBgE4ADrDwLdVc0OcLF1jmL1x4ULhUkz4riS94cNuWe0wOHvE1RkDZEQ/ujNXM2Fqip
	 iA/AWIG5n7YMvQsBrqws2HWc6wo4mE/O612l3cSEpxUZWHQO40tox4MJtpaRV8eEf3N0U
	 L3pMNuGoBok8jYdS1JpWr4qH6mtxM+w2w1HyI1L5u8/3k87U4DpN25azPqyEsQLtwTrWK
	 D+IW+pU9D2eqnvYwG6UyAu2ST83UaKPe0ezB6G3+u3wTC4/aM5ZrfQU2gRdwYxGIiZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yIeYTPg5dxjyWJyZMCkdMX69fGVOuLmMHJ15hs475vk=;
	b=Yswhhz58qkWJIeXYSGUQc1r3dIY2FNp9bLUldu5k1W8VklAXDiGjYumEt8mBUmAg2IhH
	 dpBA4R+FAAdgjxYalfcaqxNGNuBjIcaCm+zbzq4lZsD20u6Dk3k/3/Ty78L0Lfu5CBnTn
	 OjcThrtUejIIrhSKxEr+mV2RZsM+kH0G4MyxSC1Q4dqCRiEVMftmR/GaAIZj2NqFmLCB+
	 XIhQqjbos48VEIVSTIKd+Ho5EWz5I5jfWu7quFOqKPd79ZRf6JhHaOJwOwL81sy3rA7et
	 1UxuWK5vdnZRvMtffdadrnRNm2HIKVEjdwG+xobTsB+srACxWCrkGlfETgw4lt0A62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FDbNPwNv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92357606A31D;
	Mon, 14 Dec 2026 09:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92357606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FDbNPwNv
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UrsE905433;
	Mon, 14 Dec 2026 09:02:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=yIeYTPg5dxjyWJyZMCkdMX69fGVOuL
	mMHJ15hs475vk=; b=FDbNPwNvaaa4R1k5f2HrIpkNzPOFhcBD+6nFh761pV4gcw
	vPGi9TE24e748BHOzbDL2G1ZJVOV8jGWHD7uUtmOFJU2bH9TTwIH3e4OG5msqHE0
	1OykQqV6dnbzDzjI70iFYBWGBzWn9ahSFMvDjq7ZPQ5MRIlCNip+yIJgt+Ub32nH
	Js19SoENlbRckuijmFgY7/eRt9Hp8wofnYDv74eLyqATYgOamqEWwEZFy3SEAbt/
	psP5XnzeFy+Ypdu3Yv6YNlxIK8sZBoitxi4yVPW9kUcwTUM3Hbl1Le8/X4y9XuG+
	tKrqJreUXXWryNNlMO1BLeyrOakvULPpEGsJaWzw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb7ybn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:02:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHLB1671498;
	Mon, 14 Dec 2026 09:02:43 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gv4ax-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:02:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE92fI564291128
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 09:02:42 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C8FD858056;
	Mon, 14 Dec 2026 09:02:41 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCE915803F;
	Mon, 14 Dec 2026 09:02:39 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.155.67])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 09:02:39 +0000 (GMT)
Date: Mon, 14 Dec 2026 10:02:37 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Message-ID: <45063681-12b3-4c32-9c46-b9310e17dd1c-agordeev@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
 <179692144863.4191794.15200932864109670458.b4-review@b4>
 <20261211145847.9023B0e-hca@linux.ibm.com>
 <ax5-7Xrok9Iq7WnD@kernel.org>
 <d3c88135-c3ac-4ff4-83a0-3a4ccc64e946-agordeev@linux.ibm.com>
 <ax-WS4bh27T7kXfC@kernel.org>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-WS4bh27T7kXfC@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: poNz9TxxUVElOtR_pVxcSCt8t3jwG3XB
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1fb0b3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=rLNVwxA6W2wjTPJSncQA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfXyxI2UkYAW9mi
 DBs1wZvApLgIP+PjbsGmUpnbnUepxXiAkN1O//ulFUfgEehFLhCE5qPNwrTXse/bmG42/HDcqMU
 jHveSzGWm4vZi7Jf/oBwuh/OkL8h1Ex+75nDOGIlBLTfIO0dv02BgVnXeEBxEluyQAFjyiqCK7Q
 /xIMy/YnXUxQARNEL2kNBb9gT8zRJU/I6ExY7xwlvxSyrxX8aV2KIQkWDvJF30kn4r1RSVOWWDZ
 gOtS9MKjyC5b/baxHF94xkMRUj+007mtgL8vGCqexfl4d+c0oxrfbQ+Xgp55yFLIi3M7x8hh9Vb
 8xsw+Zrs2yxDfUk4ppjBYKiU3QcgI2eC2WKDm29/72XS6A0Ua26ZYhCWpb83NqnEHI9BDCWkkQ4
 StOuGiMVYofK8XBHhn4ENILvn7ZoC+DtMEUO312xEK11Fp3g+XF+NB7D0+Aom/cq7sz9smU1htD
 6eel9iPqVQ1HwrqhY5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX20Oe9te3M2fN
 hDORlAdxrNP9rTt6NORHygYxlyZBsMSf3J95EABmBK1oqtVIvWhExbecoNyxonz/AEdufmuiD9v
 S0glvNGzclD6IwpQIMyGNf9SyPJPXbc=
X-Proofpoint-GUID: poNz9TxxUVElOtR_pVxcSCt8t3jwG3XB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On Mon, Dec 14, 2026 at 09:10:03AM +0200, Mike Rapoport wrote:
> > FWIW, the Muchun's commit hash changed from fb1f52bca3cc to 41102f527778.
> > Any chance you re-run your bot with the series on top of 41102f527778,
> > or better on top of the whole Muchun series?
> 
> Re-ran it with v3 on top of s390/features merged with 41ee3769aa8c, the bot
> is happy this time :)

Many thanks, Mike!
