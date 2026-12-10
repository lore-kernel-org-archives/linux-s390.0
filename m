Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921560;
	b=TsAzGU6S3D3MdBEke0Ei4FBZUCeoQ2+EJL8E4meFkm1GvZlLQrr4rX6QkprM9B3zAXE1
	 ocZATLkFoGcG9lRM6nKZDvZw6kfa804n09PBj9RvWx4Y2rj7ZYNpyX8or6s7UvIWhXK6a
	 DAJ+4Cu9lBMoBLNQ8hfttjXsHPMK9GTj/nx7ZOnoweuc0RvSVbDWPLY8F4Wk8WJyl0zFS
	 +rbr/cphBZPY1tkhlceDiz9kCiegvvd/trnMNCiWwI/0tJ0UszgSaP09mJXsyU6r0tJuZ
	 RQbjQEhzLwbcF0d9W3597IL1svYwiX33nK6wf/P95rDcTbM1p+HbPf/BOH5m/YycISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jRY23v712ZNOpQh4gMFTQiBAHPc45yok/tpE1fw2YU4=;
	b=kL4l1jfZv3qWXtmGMPdtQDy3ATxEPMhIcyldhdZp/BZaAiWo23cpcc1NDefD8/JXfMJK
	 gznKfZOKzZZ8xMhNendPvvWRSrgM7gU1YNxwVy3fBrO5pzZm5HAt2uybhTvvQjpXkXXU8
	 47JjRYK2oq/xiCnSgW8AYwXN+SKWG+0nW71o420IWDL+knCYbUZoo6KSmmOTDbBhin2XR
	 IyZMwhmywuoAipv5loaU3kY96xtmATLrcUONuC78rvrECcPE94MwnYPh7YnMx+UDf+7x6
	 l6xxDwf+YM7fOS62XMxAsqoxkpAWmCaB98KmFU/Hfp2UPjDFS1yssGDQTpLWb14d3NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ljFdHRMd;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F76D606A31A;
	Thu, 10 Dec 2026 16:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F76D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ljFdHRMd
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGbSHR073594;
	Thu, 10 Dec 2026 16:52:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=jRY23v712ZNOpQh4gMFTQiBAHPc45yok/tpE1fw2Y
	U4=; b=ljFdHRMdPPdvK6t3F3+Krh+n6gKfThfyMvSbfwtm/UEvnUDE+/MhGsY62
	VJoRwtYAw18L6k7RTegMh2NZ02+aZedKsVxOhKk2XVckKmJluNkc85/nq8jieJKg
	tdG+boZ5BCXQOfBfNp1bpzJ55miwZLABDs/TDm1noT8EqMLyuJr7k7vPLN+LHo3t
	34c3xpR49BgD5OUuhUoLl2w6jfvmU1pekq8S7DqMaHV62xWixYn2CkO8AN5PSmls
	3l3XrbPa2xo7f2nsjiw+rBN4byi17bZErRox4ld63FWf+teylGeKrWb7fMsHenzJ
	MQUeT3MGi1r6LzUzjVQOjcakE2meg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43jek6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:37 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAF59tr2876931;
	Thu, 10 Dec 2026 16:52:37 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxh8q4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGqa0i6881868
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:52:36 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B46858056;
	Thu, 10 Dec 2026 16:52:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 262D558063;
	Thu, 10 Dec 2026 16:52:34 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:52:33 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 0/7] KVM: s390: Last fix series for 7.4
Date: Thu, 10 Dec 2026 17:52:26 +0100
Message-ID: <20261210165233.277957-1-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXxUh1Cu6pCxxY
 m3kpoIl0/exnlyR40x3gqHMmFwsupT1WgnHZCSaXJs2Mn3kur65RPwIhKVQz9hMqFnNmiz8X9x3
 TnTpOpptZwtn2NxkPnd3JZh/OasPh9DJ/OUMnwH703uoS5lteuRsru2XBAcTNxSFRzzR7jorzvl
 +rI7vShTU8bEw763sRXpSUn3MFV3lIQsB2AlIP8UDD4DDW+5CFcKvYu4uwVr3sR3SWE7WxNvPO2
 apetPdM7q1JqDgPXvD3JpK0XJJuWeUEnl3vZ30DRw+pCohqp2sHVkALYy/UFFnXDdxOpU4Yq6m8
 Eg9Xe9PU+VfOB27A9WFtC3wBGXL3jQJ8Eg5MHSK+jmzZM65bFf4hjuTF1UbhfWttKN+rhyfKl3z
 00IpI5uYOGqjiiIDgKK2aDpsQO2T2Lnrk+a0XYnCL+8bqjnb2lEdLHXnpwywKDEfvsh4Ro2cXKD
 xxoFpk/h1XtAsTQXaPw==
X-Proofpoint-GUID: uOTO1gmFmTn_4I1NtzzWwYCJLJ1ZhuyD
X-Proofpoint-ORIG-GUID: uOTO1gmFmTn_4I1NtzzWwYCJLJ1ZhuyD
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1ad8d5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=GkAEXuvOo8o2FK9w24cA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX8Y2Oc01XrfHV
 Xh3pJb11EMf9Ie0ebxKJqctBMCDyP8IL7pXyOMpDoaWfksKZ8v8qWcE8cSzjeuK3UZoxMYIFgYb
 Q0DL/djj1I4AWg/VyUTvj4PH6OgIgPU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

99 bugs in the code, 99 bugs in the code! Take one down, patch it
around. 2147483648 bugs in the code.

Anyway, this is the last fix series for 7.4, the rest will have to go
in 7.5.


Claudio Imbrenda (7):
  KVM: s390: Fix minor UB issue
  KVM: s390: Prevent removing memslots containing prefixes
  KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
  KVM: s390: Properly unmap prefixes when moving or deleting memslots
  KVM: s390: Fix NULL ptr dereferences in case of gisa race
  KVM: s390: Prevent leak in dat_set_asce_limit()
  KVM: s390: Fix noinstr for sie64a()

 arch/s390/include/asm/kvm_host_s390.h |  7 +---
 arch/s390/kvm/gmap/dat.c              | 60 +++++++++++++++++++++------
 arch/s390/kvm/gmap/gmap.c             | 12 ++----
 arch/s390/kvm/gmap/kvm_mmu.c          | 27 ++++++++++++
 arch/s390/kvm/s390/interrupt.c        | 52 +++++++++++++----------
 arch/s390/kvm/s390/s390.c             |  9 ++--
 arch/s390/kvm/s390/vsie.c             |  3 +-
 7 files changed, 116 insertions(+), 54 deletions(-)

-- 
2.56.1

