Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648871;
	b=jXeTEL0LsCUIeU3hBkFioYPsbbDj0uumQgQfx77x0kLP1NB1SAmPryez5BRxnSw2FN3P
	 GqHnd2GbUURTnxTKATJo+lUChe/6xCivRi9npDm9LCO0wseod97P80FJu83PYS0KGUWAI
	 7u3sgFcWeUVpgvKR8j98AJjmQ5E94vR6dTE/5Osvn2rgc5WEVMhOwaJhDak6kHjzMQz9x
	 PsxlyrreUrJ77GFnAKZkTbqHMn++VAVbxbPRT3mUuDBsY0r6oItqdMtxFvzcC3ddJ2bh9
	 cogsrAL8PfHlJ2nQ+ZU1matsoC6ye84qRWgMwFaAnqsQdcPh4gjGsoMft+CizladYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0n1O+lzbUUiUP0nCCg/15/9bBlzJytirs14FD0N6XyA=;
	b=C3kici//iarIP0vXlnbAEJeIJk/DUKB3e5lHIrypItSkc07tkBZrhMmtScxYKL4S4i5N
	 bu6P4N8H+mMeu4x76I8KiSVwGLiNTT2F7yUDtgRxpAPw7tFKmb5EfFFbHqBLVdqfiOiRZ
	 GniledbQs4n1ONdGvYVTnNoE6cFB1Ad5vB4MdTnDG1ehxXeu+kYrSNGhLdyTzd9T/d1/p
	 DVxqGuFeduFyDXvFdwHiLJVLBJMkB/5pI5dIRJtXxLIJxIBVHjgBfff8RB05Qlv4U15tr
	 h5Fab4MPiLQaIp6mkzhPN8CQqf23l6JEex2nFESrLzeihqm5ZKOqt7g6VooXPTU+NCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p6BpIl2q;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66905606A31D;
	Mon,  7 Dec 2026 13:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66905606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p6BpIl2q
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AULOg1912668;
	Mon, 7 Dec 2026 13:07:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=0n1O+lzbUUiUP0nCC
	g/15/9bBlzJytirs14FD0N6XyA=; b=p6BpIl2qwmsh2RfsfsrMHtECOXjKO8Inl
	wuNqNRJhICe3mvg7cqjchZo8S9Gj7uJosFjx2xiPl7VY60B/+H847Qfx15v5Kkl6
	XEgetRpLHOrU55Lxc3qa8FOnjHoCkJkvSZqsvfTZPUXO4jFMiMe6aSYBLRmn4n68
	tnQixueO4NMR+srxHy51I8b1TWyFY23ZlQ5/tn2fHELVNZ5WDNVWM1fsW4Jxyegt
	V0ngb5vjXGsU/4yQF9cQkyon+aUl1facXncgwyCzdjZ8Roav75TopzRKBffTroqB
	VZgogKzVb4nBHkM9Iej5a4xWvKCYYdQyXlrTseDv5eHbias5zkdiA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0mr3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:07:43 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYVi22396105;
	Mon, 7 Dec 2026 13:07:42 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmw70-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:07:42 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7D7fpp26477304
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:07:42 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB07358064;
	Mon,  7 Dec 2026 13:07:41 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37B0458056;
	Mon,  7 Dec 2026 13:07:40 +0000 (GMT)
Received: from t83lp71.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:07:40 +0000 (GMT)
From: Nagamani PV <nagamani@linux.ibm.com>
To: fmancera@suse.de
Cc: wintera@linux.ibm.com, linux-s390@vger.kernel.org, davem@davemloft.net,
        edumazet@kernel.org, horms@kernel.org, kuba@kernel.org,
        netdev@vger.kernel.org, pabeni@redhat.com,
        Nagamani PV <nagamani@linux.ibm.com>
Subject: Re: [PATCH net-next v4 01/16] ipv4: introduce CONFIG_IPV4 to decouple the IPv4 stack
Date: Mon,  7 Dec 2026 14:07:30 +0100
Message-ID: <20261207130730.3416270-1-nagamani@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127171824.27362-2-fmancera@suse.de>
References: <20261127171824.27362-2-fmancera@suse.de>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16af9f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=j36BV6F8DUo7A_UJ-9wA:9
X-Proofpoint-GUID: 1PTwrYtJwOM4QtlO3Fm-1jdSzJmDZjr3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXxku7qoj8ACAD
 U6vjsoA9aALJLfN1F0D2ZX4psxLvfzacyj74YiuKdD6cEWIKpbnJSLOMUFDYSGb9SukOc8YvR71
 4iVHC2oCXl4gHnHUuBTKOp2+mvEMT4d/NOu3IPFyXuA2Nt7Oz6sfeUHvHe5GwptBzALanpnQ/rf
 D7Z1zGPNH27+qJzrc1uyjGR0bihqEiEtyYRxp2P8EUDGxHXFDdc5+c7Ei4Mno+y+ZsDFXzaydet
 qTHgRi8l5GGXZLnEUoNRhSeQirU9zm63I1PJiY+w5PFB0HZukEoLYpwLnQdIaJyAe3xjt20EhHd
 +E9V6OOvw/IhXI/g4sy4mZWtawsczJ557+QEM3VS8Q3hHhwzTfnaKoE4A1bBmkuXfTaCup3Gb1L
 xQ8U9oLCqnyT/d4uDUXERZNyTZC9hdJsmG/NasWXo7IA4C1UeDI2Pe90YWdr0P+FfTYEYRAdMZQ
 L3070QXmSMy1zv7eIIA==
X-Proofpoint-ORIG-GUID: 1PTwrYtJwOM4QtlO3Fm-1jdSzJmDZjr3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX9lxagzi938Ll
 /DFBrgM2Req0LIavJgHFpZ0vVnFbxbKa9FuojgOYAQyHWlSb6EfAh0OPuhntCDh32RgBJ143XM4
 suNKQSqLiZ2WYTg8li4D206lpSyG4YI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1011 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

Hi Fernando,

For the s390 part of patch 1:

> +	depends on IPV4 || !INET

Gating QETH_L3 on IPV4 is fine for this series so that IPv6-only
builds don't fail to link (verified with an s390 CONFIG_IPV4=n build).

I intend to follow up separately to guard the IPv4-only paths in
qeth_l3 with IS_ENABLED(CONFIG_IPV4) and drop this dependency, so layer 3
can also be used with CONFIG_IPV4=n.

Reviewed-by: Nagamani PV <nagamani@linux.ibm.com>
