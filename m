Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214332;
	b=sXKQkMnl5FaSfUWdBK3mh4fZ2FZyxG+qEs/udOHnMZ5uIli3fq78Q4UG+lXw7F+qqiiQ
	 esARx+gSk5PP9RS+2VEMRCZAa46vieqKAt8E5cfRyILT31zk7bHugLbX3df/10wD8ju+p
	 ujFm/1nkbehN+0t7l2rMBFj+ytFLm0kvZ039SMf/DC828DmVlFBN83GrcUSlh9w/tBlX4
	 PM+K5C0iyW5/Jy1LbXzsaw73aXiKWPWLhxrDJkUudKwrZfJa8wuSga0+zkJF5M1mjqJr8
	 Ma/CEsHXFalbRNrgmrHEBOZ5HmCX5c1FATFwLUM0ycbXpA6cNXdz6XFuTbRtwIlXzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nc9i/r+bVR3LpvHQIkuzRBrOcCGZxao9ik2mxeJKP2E=;
	b=RaP1b/8EWpN+BANqj7fqQBsUQegTPmUOo8hIS3feJSOnpYHnDtC9A6midMqrSSelEm5/
	 INCVEb+V8Ax176x6MVCX1XtNyCiF1z55rmjC/GoghJX6RjFnafBsmBNEV4yoZ/BJuuCRZ
	 smGvE9h9v6RxV5L37GTAXCPh6NObjcM6Dj8DSYqZjWnm8fpDTfaZh1UJYRDyWl7IRmZLe
	 zBBZyXewGmB+7moLv4Z1BjvLmpqTJyfpLIeaJ9qpEobcugrImMYqzX8ZbWp5H7QPyrjgl
	 6a3p+zNSQvvhHhHAT3CTBUkVK3NxYLJq/03NijyqhDryBat1DAsHCG2hMZfYbIPrzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HpenEtrm;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EE4606A31A;
	Wed,  2 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HpenEtrm
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMTYK381767;
	Wed, 2 Dec 2026 12:25:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=nc9i/r+bVR3LpvHQIkuzRBrOcCGZxao9ik2mxeJKP
	2E=; b=HpenEtrmVz8kJ5A3ePntmRxpxuAbfsYF7Jmnb0+37mdpOyqCBnCu+Ul5U
	Mt5KJY3mR8QRifaaeFYdZLIMVl7ppBwavB0fk3qmhIp4WpPyy3tYShQuovnnqh0V
	9sO+vs92g7B8frig/qkdHTMHAxPlrKq7hhMuVvRtj9z1vs3fOA1b/wmsbKnOguwt
	ZA/oavgjhePcdhmwK5IaH9QwzgUSUt69jeXcAZs07D+V2oMhdYAG3p1U+rRhEj+k
	ygTUIxRyBWzRNusu9nQWp5iHqvvpTq4aDEpF/OJuk2lfIBmdifS9XrzKtLsB3ETV
	zFvAAvMciNEoC7kRDkEGhhTEBa96g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf41rxq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:17 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BVFHj4173537;
	Wed, 2 Dec 2026 12:25:16 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fw663-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:16 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2CPFKS18154232
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 12:25:15 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AE36058055;
	Wed,  2 Dec 2026 12:25:15 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9EE0D5803F;
	Wed,  2 Dec 2026 12:25:13 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com.com (unknown [9.111.87.152])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 12:25:13 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 0/4] KVM: s390: Third round of fixes for 7.4
Date: Wed,  2 Dec 2026 13:14:06 +0100
Message-ID: <20261202122437.289764-1-frankja@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX389Llr5bse2w
 fCQCseTh0hPdsp276CeL1SQ6kU1isbcbtxoRynECh95HWsakbCxpns25NHcDR1Wtb7LOFoQE6qe
 DukKiwURl3fJy2CL1rT3/t3pD6PMfM4=
X-Proofpoint-ORIG-GUID: kOTCVHsBJjoAdhhprO_CMIU31RwHiH3a
X-Proofpoint-GUID: kOTCVHsBJjoAdhhprO_CMIU31RwHiH3a
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b100e2d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=DK9DY2uTxvvdnQ4eJVcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX0hCCvd6htVvv
 d9gwJMud8FzbLyPtjdWoMExl8wXNGODF3bNbu+DK06t9HJVNc5VIma2WBzGeu95gMvGVF8jj4pt
 dlMYeVp3TC/lJ/J19VxEsOz27THFoDLH6RWabKLlvwBWTL6zJvdBA/ozrM81xYGIrmTYTYBGBKB
 nABDOXCgocEM+DNU5IoLTBQhPF477xkcWRoIp3CFMg1DqLAN2ZTYYeWdX5R2PtFWL5jjD88Y5PY
 AanE7u8JUZ80YCUyvw8kMVOcMiw0Sa0dywiesVsL241I6XLR+zfpMcnRAyILzIP9Ly7Ggr0mkl1
 UoXE/+LRxMBQDtrCa2EITr6cvvfnAwPcc+0uFQuf8Kqq0LyixNAwB3y+EJkCbDhCcZ+B5bqHfaa
 jSRbbPsLxLt5qMIaI2xbJEbUJaqNEOJpzl2C/MSxgyxSL9ovlQBvhoqv7er85aNvsfO43488SK+
 WE0ERT2QifI68+67z/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

Paolo,

another small haul of fixes for s390.
Two are fixing VSIE state manipulation behavior, one touches up my IRQ
kick code and the last one fixes MMU migration behavior.
The VSIE ESA fix also has a test patch which I moved to next.

Please pull.


The following changes since commit 6761f65e6823876534a9c3eec4cee1674dce415d:

  KVM: s390: vsie: Fix pinning using the wrong flag (2026-11-12 15:11:08 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git tags/kvm-s390-master-7.4-3

for you to fetch changes up to 7d0dce6d8913d06fd0789cafebc184ce96b4e631:

  KVM: s390: Don't kick vcpus for floating IRQs that are no longer pending (2026-12-01 10:04:55 +0100)

----------------------------------------------------------------
Memory, vsie and IRQ injection fixes:
 - Floating IRQ kick improvement (Christian)
 - VSIE ESA PSW manipulation fix (Yvan)
 - VSIE early validity state synchronization fix (Gautam)
 - Migration MMU fix (Gautam)
----------------------------------------------------------------

Christian Borntraeger (1):
  KVM: s390: Don't kick vcpus for floating IRQs that are no longer
    pending

Gautam Gala (2):
  KVM: s390: reserve mmu cache before stopping migration mode
  KVM: s390: vsie: Do not overwrite guest 3 state on early validity icpt

Yvan Janssens (1):
  KVM: s390: vsie: Rewind the PSW of ESA mode guests in the right format

 arch/s390/kvm/gmap/kvm_mmu.c   | 15 +++++++-----
 arch/s390/kvm/s390/interrupt.c | 14 ++++++++++++
 arch/s390/kvm/s390/vsie.c      | 42 ++++++++++++++++++++++++++--------
 3 files changed, 56 insertions(+), 15 deletions(-)

-- 
2.56.1

