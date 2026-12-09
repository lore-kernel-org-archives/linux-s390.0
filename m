Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812732;
	b=gnqeYrK7KwskG7gf+ZIBJPTszy8DgU9RglIt0jmNJfv2Iy8SAGmfZh1//LC54qroxPve
	 cjJRiIuXAwm9yAwd9SBfnk+xKnuCaXo7DMVptuMbrFagY+4+gDcY/VdlE72HDbh0ScXT9
	 vLin/8jNjmhzjPNwqe+abOzM9GS4RRdhqTdyvYdkmnRRPwODM3jKg+TSlOPKVezDA89kD
	 HJFu6AdpLZLeiQSVCJI+uhaxm3xCjFAlV/lymOe+CXT/RfafnqS7zi8CNaILj3wgWXk0N
	 Ygjb6uh6V1H0qAI4gSC8Zf81vzbmytkKeR93YIfwkBxBh701v5Q876+PjDxg+7i8A4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uCcHQK55eiJc5LymNvm7d4oi/jQVzsNLz4bmZObxYDo=;
	b=Qi+MAmXVzuhydCFGgxWZDuFOOZWWtPQNXIHcoaGMJa73sdWDYBL99Ty4fj00Jtj99ZRQ
	 2Wr6NtnHAbyLvETeTMk8VoxgVTOf3UqLuvVtoaKWr13HosF+jgYfIf1W32XbrtwEHKnLd
	 44Or6sFAHByG6HKuyRl1jZEOPHa0qDr2cEaZY/KzKGdvM6d3v2Kvuc739lrmH5eWXP6BO
	 XwQUjClDGxwZLfBOp8b8kDh1YgaqBJI/eZkPjs6s5rZ6FMlSmBAiorjC/XJqGOCalvuPh
	 i6E2G/gvVYILh+jdlG8n/Zc7vLB7jaMvov8/xeYomw+Pz0ggqIhYCtI6Aj2OFB6dFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h9r3Y47v;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E506E606A330
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 10:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E506E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h9r3Y47v
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUfWl3495359
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=uCcHQK55eiJc5LymN
	vm7d4oi/jQVzsNLz4bmZObxYDo=; b=h9r3Y47v691xwEuABU2hQJ77N9iK0BKVP
	lJ/MwgCYh0WqBPAIVjyF1lvlXWa5Bn/v5VNStIAEQSEK2/po/PCns7ZjRGiwYFyt
	Un2FoTMRbJpb9OUwKvOxNSWziqAUatluY/8IndjdeXB+4OPtHtYgh0AGpvNMO96y
	zHybaKjupTYhHeSCS83wG4BeOIIITTM3AEhhRYV63vDg1rtS5bhctw33ntoCTzM4
	ze08r2IbqVFA0tUwhbplL3+t9FOYhtdSUU6nqfwmPX9Os3DpAQbFYCMYs3Iq4+7E
	w3G6g+XpOJeQOg3Mh0HEdH7CoXF6Sm+Jw+aFoV9wosoBv6N9wYuRQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qfmps-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYWwj1285092
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:50 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjmjgr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Acnra30343852
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:38:49 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 095B55806A;
	Wed,  9 Dec 2026 10:38:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C228858066;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 4BC8B161441; Wed, 09 Dec 2026 11:38:47 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v2 4/4] s390/dis: Mark insn_length() __always_inline
Date: Wed,  9 Dec 2026 11:38:33 +0100
Message-ID: <20261209103833.3954749-5-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209103833.3954749-1-svens@linux.ibm.com>
References: <20261209103833.3954749-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: dgckfc0hAvA-RTOXvq7H68Pkc7As9vla
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX2jmIhMliPmN+
 +24+iwLkon4SWMje01iJDtGzMwiQqgsUt5oQc02OqINWPIhceQgBWvwKmjyQikdyefOe91xq76b
 bc0xWojAsUJ4jqzUcZAfGUp+2IlLrAGuG1JJX+BhdbqqMh8BPEoEeNieTDEt22wYC7PL8hyFwG2
 V2j0KF+yNTtrL6oTk1L5xbG8l1psoQm3G+H66mFbvfcbe7E/q2Ksk9MiMYjVz+McugiuvYebW/Y
 q1BejVMeRtL+DToRI8vMOJ5bckfJqewmosJ3RE6e6i4OexxV9+7FDTsruuAdJICAxr5QpBVNBDu
 rUO6lAU3lyNeexmxkX78NPUytdN1yiBbYjVru7WdCqTravhoTAmR5Z0ADziucvyXyUfC3KUG87T
 tPYUuWJkNUZ0DbN+y6sdMvqN1FW/hoY3bY/jldbGx7Ea6IXFaTevcSqwP+/69z/0UB0BMRyGnJ7
 OS2QG6N+mT0GKtfAdBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX0qCVwf04AKWp
 ZmTIeTUPx5HD7JARYXOOPsrIZp1UvW/+LNlJUJjvIlJ36Nk3bhGaCIQIcxjVcrU/lTv3EqS0ytL
 ss9CgrAsuMSP6l/O6FWtHKSSBCXZQG4=
X-Proofpoint-GUID: dgckfc0hAvA-RTOXvq7H68Pkc7As9vla
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b192fba cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=nuAVJLk8mWDmZIUzaTMA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

insn_length() is used during kprobes single stepping. To avoid
recursion, mark it __always_inline.

Fixes: a882b3b0676f ("s390/kprobes: use insn_length helper function")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/include/asm/dis.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/dis.h b/arch/s390/include/asm/dis.h
index c18ed6091914..3118ea7f8337 100644
--- a/arch/s390/include/asm/dis.h
+++ b/arch/s390/include/asm/dis.h
@@ -11,7 +11,7 @@
 
 #include <asm/dis-defs.h>
 
-static inline int insn_length(unsigned char code)
+static __always_inline int insn_length(unsigned char code)
 {
 	return ((((int) code + 64) >> 7) + 1) << 1;
 }
-- 
2.53.0

