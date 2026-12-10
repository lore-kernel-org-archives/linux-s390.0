Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919755;
	b=DkM1PYqtjAc6oF0a3KeY5OZv0VKkwTdKuedXTvq4i7lq01WhZV/0e7KzerZ+rYw1TGNq
	 h2lRS+iN/kQu3hfWGrGmikE64g4gDVjT3U8XeAbK5evFVwQq52vb8apxoiyMNaRoa1771
	 IPz51K7avyzGxXbgi+cz9ObNl8kvr0XL0hE74aAQryyW+tVHlxH+E0kG0wFOpuHo3WW3R
	 18rToH9rfJnQwqC6prN4Trk2EhbMgUAEpV40i8uueICco19XSHkxNxuvzV2lP90ynpc/D
	 77bvkNOHVJPVoS2wiRFhCgAl3oJK1y6GD0EeAx+dg6qUQk5dOUt92pafoA+w6vijFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jcbx0jwZnTdsqpan5jSJ4FzuPoshQiZBKyKwwDiqMtM=;
	b=omR2R7glREyMEw7DaVagYj593NPx1Z+F1hmm7EZE9h7nwFnRlQqksf+8+Qd0JitAswtM
	 9aypEFikmIEyH8zxnw+sJFxm3o1wGT4bEebEzWZZeHKLK6nb2xuvhCYTR4xoyIrxzWn7P
	 ivXJ7SXZWKhsQd3y220VEXdTDI6pCu5ThtflioH+t0easprWnpo3dospDNTU4C4Z0A2o9
	 L2eIt3D1CR1W6SGcb7h1C0E7/V12rceizx/G1LmE/D6Oz0EBsPG/XAc3u2REHD9EWKrvX
	 4kLuKWvJfen3mCZLhPLHFczwdIjQhcXKtksHcSgMISErSHunbAXiVstn3puHk5fEVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="a/Vg6pfv";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DEF606A31D;
	Thu, 10 Dec 2026 16:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a/Vg6pfv
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADCmeU3502885;
	Thu, 10 Dec 2026 16:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:message-id:mime-version:subject:to; s=
	pp1; bh=jcbx0jwZnTdsqpan5jSJ4FzuPoshQiZBKyKwwDiqMtM=; b=a/Vg6pfv
	ELQ72xUy29hvOnfKOMfctkxqN9DAAvcRbMy8h0IcEuQPE4x3rZw381a6eQJDmt33
	XA7YJo4UQ6INn9c0U+JmupOTX8FigHUNmBY5TKDoyX0tHrr3LPgVBnfUNxp42la/
	PKdJ7T6wYJlqGCBob5quIXfpmL+xOG0TvsJAkJLkCimKnSpSJnpMMA2vN00j9Z1x
	RWcTBBRDGGxFfu7+M8VFFCRoXFB6XFUsEccRqFJD+CxZ8mtw3daoXUDQcaZkiI2+
	CUUZB9OoWA2N9dZugeV+Qwn7vgMXo2m0jNrSM8+cMTk+nO/VzceIt5paGhrJTobH
	lg8SNMlUZVWKpg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4a3ht-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:22:33 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFC3uD2876903;
	Thu, 10 Dec 2026 16:22:32 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxh3sy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:22:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGMVwY26870466
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:22:31 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E86CF58054;
	Thu, 10 Dec 2026 16:22:30 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BFB2B5805D;
	Thu, 10 Dec 2026 16:22:29 +0000 (GMT)
Received: from tuxmaker (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 16:22:29 +0000 (GMT)
Date: Thu, 10 Dec 2026 17:22:24 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] s390 fixes for 7.4-rc7
Message-ID: <20261210162224.3350178A59-agordeev@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXyh3Tyc0STeoA
 +SdiIeTLR1a4JLrohO+Ipwy6rkpp7zHhaAsGa5MnPDy8rPhA5hv9fz1soeV6GxSiAUPDQAd6+GI
 +kO2fRLuHO+GpVK1+FRgrMJEBXtyWmzOUzIrXMFfV09e2BbeICz0Uh/XqD/sz/lc7B0TkVdR/LZ
 tzYx2KqX6/CZC4uDnq6L/DnKVZ9XoBcLqBkiSjw5PHYbTpCcTMDiqgNqvLU0XeWnDwtvFu/limg
 UI00Qj1dOX33i77GbY7+bvGP6JPXtqHuCRTrZWC57sbFvKQyuFn2AlTlgfjUaZDCLr4T6r9rbew
 Uv/PRE1MZlOj3hm+T6pmx4oIGmQQjl+etp+RwL5wIaBIGY9SHHy1nBMX6pKuMXUlR9k2dehXJXF
 +riegN3pprs8e29ZFMC/+Wtt88HEx+YqLfNFygfxhOUrMulliE8f6wyqYY0Nc01CF5TEmzlKEit
 bNlLzM+Aa8HTn5Htq8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX6SvFOMf7XgD0
 6xCqP34fFmUFEKsRQcFjAdIhGDcVdvjyJYiLsPTRP4PTowx4o4MK8oPp0seWaYNJ6xCw+fmxofo
 1p46Vf9C1KJWw0p2YJ2Wb3jPBuPde9I=
X-Proofpoint-GUID: l3FfPua0WSKDzjRImnux0hjGe_KQTyxP
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1ad1c9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=IyH7Q2zAo4-puMPHvXIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: l3FfPua0WSKDzjRImnux0hjGe_KQTyxP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

Hi Linus,

please pull s390 fixes for 7.4-rc7.

Thanks,
Alexander Gordeev

The following changes since commit 23a04cb4f2bdbfc87fc4e1c15450e7f8cfc9842a:

  s390/cert_store: Only allow the kernel to create cert_store_key keys (2026-11-23 15:15:58 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.4-4

for you to fetch changes up to 7c102427a00a2521b5a43bd4c9024de6d90b53c5:

  s390/sclp_ocf: Fix calculation GDS values length (2026-12-08 14:38:41 +0100)

----------------------------------------------------------------
s390 fixes for 7.4-rc7

- Fix OCF event HMC-network and CPC name length calculation to avoid
  a potentional read beyond the SCLP GDS name data

- Make SCLP GDS event parsing robust against malformed event buffers,
  which could cause an infinite loop or out-of-bounds read

- Fix a vmem_map_init() panic with debug_pagealloc=on when the identity
  mapping has holes (e.g. standby memory)

- Fix crashed kernel memory write protection, which used a physical
  instead of the virtual address. When CONFIG_RANDOMIZE_IDENTITY_BASE
  is enabled it failed silently

----------------------------------------------------------------
Alexander Egorenkov (3):
      s390/sclp: Bail out on invalid GDS entry
      s390/sclp_tty: Bail out on invalid GDS entry
      s390/sclp_ocf: Fix calculation GDS values length

Heiko Carstens (1):
      s390/mm: Skip holes in identity mapping in set_memory()

Mike Rapoport (Microsoft) (1):
      s390/kdump: Write protect the crash kernel memory by its virtual address

 arch/s390/kernel/machine_kexec.c |  7 +++---
 arch/s390/mm/pageattr.c          | 53 +++++++++++++++++++++++++++++++---------
 drivers/s390/char/sclp.h         | 22 ++++++++++++-----
 drivers/s390/char/sclp_ocf.c     |  4 +--
 drivers/s390/char/sclp_tty.c     | 21 +++++++---------
 5 files changed, 72 insertions(+), 35 deletions(-)
