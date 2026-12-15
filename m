Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335606;
	b=jVCN11hB8HPEr9VCaw5Iw93esqMfZZJRkdQG5ojXjIClzPxKWHvoJbjjtjEfSwRVha36
	 DXOJPezOsJSASp4XeWHh60HcQC3r1+aZ2NKg6j/ELlFdnfo+nwRs0srOjFbwQ5gPr2Y+e
	 y5o2hqhJbKb92Egi35+dCQIzZX67NxFfoTH5RZ9/TQCFC0v2Lj9EOwbEcmx88SYQG+TOn
	 Z460yav3Mx3wdKhMBH4NOVPCGKjpJvBdOj7rNnuQadtq+GOFOQ2GV/rB0q5THuwNa5qbh
	 tviiD0AjEIW6V7eaNrur2I46Rsj0T6biwQF0SpRQMmgA8S9NOWyvMH9t3/2VHLxc08Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0QAMH8uv9UiTBJwAj69jQB3noFLVGYBWuLSgzgSuqx0=;
	b=4lULoi01WM5WtRVqwtvvGLD/hYuVMGjHHNDSWluxXGJ0j9EteTDwxjL5AfBW4579JHgN
	 X8crLkogAMUoE95+RylwSHDw71rHtG7UkTUo/PtbKxHmG5V/qDvnvjvohHlQFMUlgboUn
	 PTU5i8MexhRQKA07c6Kp8p3ObyHqXYEDLON5woKDh0OoPNGl9YaVUHFvSszx3DLmcGhhy
	 oqbRRx48xmHwWQQ0DR7/MddZnYs+CiTdr2z0c+4ZifghF9Rp8Y2q7rMnl8vEfEDUevKfB
	 RZ38XK/P5+jMhdWtTNKzh2jevZxidDTQ1w+nedI106Njoz7an1h65iedAqYLI8jBPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WNUZG8+b;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5A9606A33A;
	Tue, 15 Dec 2026 11:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WNUZG8+b
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UFgL3625131;
	Tue, 15 Dec 2026 11:53:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=0QAMH8uv9UiTBJwAj
	69jQB3noFLVGYBWuLSgzgSuqx0=; b=WNUZG8+bMJDHImX9bURGYNrR6B/139H5P
	Dq/R3YSenWEMHwLvVQnypuWXzB/eAW4AiiQpVpncSAGHjvkIjwobYAAZbdVXWZHJ
	jTKoxQS9Q9uT2jI1s6z71hQqO0lxXmFgq5tq5KlBn+pWlBtJl6+CTjgRmNuESqSO
	QQCFtYEzvpe2RyrJcWq0rRdFLNg9otglDOGEJnOjYZyvEMbvuSlbmwHGzzzRQ3ie
	eCRIjLAJEqyqFoQzGy786IgIs3hsn7ypqgtuerLWNwH6eDI2mc3MZ/TZjwNX1vU9
	LAfylOHOGz5SjJCjLqVvyUG799bZCCbOzrUIOtfRAk/nQ/ORBDDgQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpkg9c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:53:16 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBS4Q82280616;
	Tue, 15 Dec 2026 11:53:15 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt82r7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:53:15 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFBrEAG30409454
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 11:53:14 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F1FC58060;
	Tue, 15 Dec 2026 11:53:14 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F3F058059;
	Tue, 15 Dec 2026 11:53:12 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 11:53:11 +0000 (GMT)
From: Jan Polensky <japo@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>,
        Gary Guo <gary@garyguo.net>, linux-s390@vger.kernel.org,
        rust-for-linux@vger.kernel.org
Subject: [PATCH v2 1/1] s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=+backchain
Date: Tue, 15 Dec 2026 12:53:07 +0100
Message-ID: <20261215115307.3709145-1-japo@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202163721.2587240-1-japo@linux.ibm.com>
References: <20261202163721.2587240-1-japo@linux.ibm.com>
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
X-Proofpoint-GUID: n2a-CekOEr7AMHU4GhgCzUDE-k5t2Fox
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b212a2c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=-Ez5TdE009pfIDZhwIIA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6+EWMez2EJom
 sMsBgPkps82CgKJIxsVJP9gD4Y9kf5PaN/6XNhthKPUPB51H2WyDIsouEXfRaJ6FFQRou+WrxwO
 /9B+vcsJzRvxCM5raxnjgxYlB/6KvQ0=
X-Proofpoint-ORIG-GUID: n2a-CekOEr7AMHU4GhgCzUDE-k5t2Fox
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6qoUHp3w6mun
 7Ko6laEsMroJvRjALFVtcDRvy5ySQ99f4+/eSfEIr1A2lQvwnj1s6RJt77m8Saf85rB9dvrImiV
 ww4fDFprPuahWVKDO5dl3y4fGGAjfnkKNcLGcmPtlZKjhcYLkEyeFaZh8a67YTOkUdF7zIrFajY
 bZ2ra0zj3uWzWOj4iaoVi5rXSrwvqwBnc4EAoRKTvI6B9GG4TxLkmaMXk71dW5wn33YR0uJxaie
 lC+bsirDgXNzaKlamdQhGnSKQdSmdowCoCCneSB2594r5uvtIAWn6WawNxHA2K25ZwthMp28zjp
 f0sFQ/5dpbXHgQHAlSOTAgmVMQCOQYIsC6sLgRqCUHDqXgzNZcxs8o8+Owf6CHEdIo3akvyFZg9
 2hl9KbLmlZxRwWsxwmfU/K2qtcPw7a1eOHwuduNxjY/yngb5HdiBhi4MXBbeXZYpjUtQoALl4It
 1/15TGsPrzZ47YI9gfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150045

Newer rustc releases stabilized backchain support on s390x and reject
-Ctarget-feature=+backchain with

  error: target feature `backchain` cannot be enabled with
  `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead

On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM function
attribute instead of the generic "frame-pointer" attribute. Older rustc
releases do not do that and still need -Ctarget-feature=+backchain.

Probe for -Ctarget-feature=+backchain and fall back to
-Cforce-frame-pointers=y if rustc rejects it. The target stays
s390x-unknown-none-softfloat, which is required to combine backchain with
-Zpacked-stack.

Signed-off-by: Jan Polensky <japo@linux.ibm.com>
---
 arch/s390/Makefile | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/Makefile b/arch/s390/Makefile
index 8b712cd85fcd..3fc524f858ae 100644
--- a/arch/s390/Makefile
+++ b/arch/s390/Makefile
@@ -35,7 +35,8 @@ KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO),-g)
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO_DWARF4), $(call cc-option, -gdwarf-4,))
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_CC_NO_ARRAY_BOUNDS),-Wno-array-bounds)
 
-KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack -Ctarget-feature=+backchain
+KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack
+KBUILD_RUSTFLAGS += $(call rustc-option,-Ctarget-feature=+backchain,-Cforce-frame-pointers=y)
 
 UTS_MACHINE	:= s390x
 STACK_SIZE	:= $(if $(CONFIG_KASAN),65536,$(if $(CONFIG_KMSAN),65536,16384))
-- 
2.53.0

