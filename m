Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803477;
	b=tV1T0kc/6jgfY82qUXmCRHLd0KZZGiDTSysX3fqWO90BMUiym6geOXRJzpsMX8RwRXVl
	 cY0NmPUH69hvRRtmiDw4QhVt6lPxCWoS3F8nKp9ANo/BEroYWDxB8vd+GAAoHQ78gT3iM
	 DIl6HtQJU/fp24r51ScH+psaDugJbTnK5daUNUhd4S/6fgJ8zKrdFp5JrLDZs3hK0InSJ
	 kSqVcy21QNRrk4KXgWuh7h3IBQhoD5ShN24eN9pxhy7FvKhhiu/9/1+N8rXI48olvSY2s
	 YnmZn/6/j/z7D3uEkEEOapmU5og1LST6CI+UZK4I54qpyrGHira4Ho4Z1sN70iaj/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BobMFJog/0VZJMnzOvjofvdtVsl/qkmK6ur6THeElxY=;
	b=AlC/DM/0pigoPukZyaMtjQEIoVAid7pwepFqQ8E0JpwmV3BFQlZhRDfCkpIMJid8/VOQ
	 ur/cQwRjrVeyUHGWEu0JhDAFwsNCeLHaC0/GmiOZ/LzFnSD1qwpq9ML3GvKpOvtHp+n7V
	 VKNDn3kxJzrnNFxCLJSID9/LgmuIFKzpXS6ybC0YIylVBTUy9j+pDs8UYefrVp/NEQps1
	 FGC3grsXV+mmqFkrFcgVXdfw7pnm2asz88yfNVFn/vJpBAqCKgZ3PQVYv9clUUR65/nJA
	 5jtCSLjw3hIzKcq7QJ8gZIN3pXJk6ZA8YbxeI6u+e9feeyzm3JoZ0ckyZRNxXiSZPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MeNIJ1Ub;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D86606A32D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 08:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MeNIJ1Ub
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980HPn3179543
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=BobMFJog/0VZJMnzOvjofvdtVsl/qkmK6ur6THeEl
	xY=; b=MeNIJ1UbY/UyispJ7eGeJ7Yndu4MUZSfttd8Y4PrCXCZ3sB4faUb0f9i7
	qhapS8SbSbHqZKhHghDs+zmlccHw9sW5P0CjTMYr3b6qTQj9oLDzu/PVQ9fpvBlq
	joPa3gKs4JmvHwOwkDWi6k7P/0jEdGQv2MHe/VrGRZ2oDylx0nE4ChjQ27Pc6diX
	1Vj8xbDZ+aV/t4RTFjvF0zKY+eBT1QDgWJqaTlagCcIykRIdWq2bCHyyCIjsRDTj
	4/1ZW6r8e4OdvVhCLLwtaJuuscYdixoUY831ZV6fR7wHsa/o04qo5HzotJQzOnfE
	Yh25neSz1si0dcBeqiDQg8evqg6LA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qf19b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Yip31214639
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:35 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6kxnc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B983eKk30016200
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:03:40 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3FB2758055;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1388358043;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id CA275160BCF; Wed, 09 Dec 2026 09:04:31 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH 0/4] s390: Few kprobes fixes
Date: Wed,  9 Dec 2026 09:02:43 +0100
Message-ID: <20261209080247.2906800-1-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: d4sSbnCr0SAGawQ0DDIPFp_l5A5rx5zy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX68dG76dfXJP5
 q1ImKRwQ3g5eB/GkiyGLOS75HlkJucEoYrLf9cIxP5amNqPNRvGAkUxR+kQ4gHNDHw9kRD46X/H
 /dINj/AUkn131E/Vpz3Ldm9PCAP0baadMyLThaaNODNuN9gqtDYan7B8fhvbL+QnOMgcGuXDfeA
 J6oJIq2saaS5b+P1/i0+TRfzkSBAqysg4+USUMXcF5qa3mZmNk1kKo/IzvH/O4fPFcjQw8RiTRX
 5LEfoz1/vViLpKwxkScUVth3R9xg+WFLTgYDGQP0nWB8OOCeVeKAqKPPU8zmnnc14WCyLEhS0ZH
 3MzVvo+zlGtKds64NTTmwp5VmHY7ZcPmnTxTfdevLQQrr4/vE31vVYocd5sTLMaTcQ5KtK0Kmj5
 FPTBRFEwsywq+cvER/BvIdHfORxkO7JI5fPAUXwDEMT6H+bPJkejhUQ2Pxi6T8OkQoITY5jyMqD
 SfRsXys3njZ5PRmgmXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX0437x7SMCke+
 xRAH8k7etjyAIj725zHktbPOkvakJYAvSteFLVl+7kxIGAScoRT8I/hoDtBY1OT0wLZeZqC/el6
 mqemcmisChx6amIg88z8XtnNQ55aSRg=
X-Proofpoint-GUID: d4sSbnCr0SAGawQ0DDIPFp_l5A5rx5zy
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b190b93 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=MpuDktjA_8r2J7jRwnMA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090028

Hi,

this patchset fixes a few AI findings in kprobes on s390. Mostly
recursion problems, except for the first one.

Sven Schnelle (4):
  s390/kprobes: Ignore per events from user space
  s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
  s390/probes: Blacklist functions to avoid recursion
  s390/dis: Mark insn_length() __always_inline

 arch/s390/include/asm/dis.h     |  2 +-
 arch/s390/include/asm/kprobes.h |  7 +++----
 arch/s390/kernel/kprobes.c      |  3 +++
 arch/s390/lib/probes.c          | 21 +++++++++++++--------
 4 files changed, 20 insertions(+), 13 deletions(-)

-- 
2.53.0

