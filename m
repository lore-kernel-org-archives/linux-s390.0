Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921700;
	b=bBxXfb4o+XBxhfiTzRxlvB7SzfkYBrssjo/L9zcFJqT1wETKPgPt73KbrbkAuhYmEaZK
	 qqQuFz3C47N+Z5+gE8NwyWTJGWmUDssLBIwM22l/YutcDB7ZHR/Bg2gxOwR+BX+a88siV
	 UxYBUp6bvXK1LIGphWUYJCvjamg8RTd6xErhi1Rm4qVAO3Ay/fRmJtS/H87YZYOInZyBI
	 8IVcKQ0mxi7ksmxLlw9k2B7n2GR4jGIjqqJ8Z0DczPdVFaFbFEhXgPMx3UgjJ7gJ1MsJq
	 UQpyaKPmN8lGNLDXooJzDM0MJIkeroKRjLD+55qMSPF54RBEYksMZ2uexfW9U6w8v1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X9H0oR8hSgAW5lKQIMSw+SEi/PqsB4NA5m1cyMEWCw8=;
	b=V2o62juzXolPb7Pi21zCh/nXWGHu4067bNZ06u8vhDnsPlXEKzCKMaLuS0btxgwm9/pQ
	 49nAtD3Vk97cMMwawRPkRDvNvtNnOdtEx6mntxbfaE1dhpBENM79Kb2qHxN9/kDZFQ/sI
	 R2+cqJmAzBtaYpPC6K9w9BYLDtcyHBZ5La8qlb8lSTRPbJ+97oBKBbBm6Gy4MKCtfwikv
	 HgZpz/qHIbsINiM/R89bOc3buiHP17v0+HV/sKP/B9jFnLFEiNRYBj6rcjYtUmENobwE7
	 7+hYwOrPLk0pU6BIWY9At1F2QlUMVfI8RVVZtZbC8BZqgWLqTxmpF3T+7qpr7OjxdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i0Q1FmjP;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB15D606A68D;
	Thu, 10 Dec 2026 16:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB15D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i0Q1FmjP
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACISDe2219741;
	Thu, 10 Dec 2026 16:54:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=X9H0oR8hSgAW5lKQI
	MSw+SEi/PqsB4NA5m1cyMEWCw8=; b=i0Q1FmjPX4sX3ZSuEqhZnDtANAFNxM0Yx
	8QOxEUVWW33u07ZYYDLNvJtGK7aca3soBzULnAOcWucEu/rI6PMsnz/LZRFWSURw
	aMzNFenFZxh97+y1dUvSB4VCnWvp75znyXfAoZUXS6oR1LZKFi9ctCGCUhDjOIaz
	O7bRi2ferM5vQWw6YzkqRZmsqJj7TqbBZ1CAOfROD8wfJSSc/sTmykIZjhMvD2oV
	K0tcagE7vQb2pQwBi8WbS7nNA572eEImPKBlRQEVe2Ob6Z6cbNqKCIdcBDuDbRaO
	EwjlFFZPM2tuWZ4WMXLJm8Gg6Y/Z0Ro78iZBYaaery07JGU7dvp7Q==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y6jk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:46 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEE2XS146039;
	Thu, 10 Dec 2026 16:54:45 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj1fnx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:45 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsh2j18547420
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:43 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 52FAF58056;
	Thu, 10 Dec 2026 16:54:43 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3188258065;
	Thu, 10 Dec 2026 16:54:40 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:40 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: Ian Rogers <irogers@google.com>, Josh Poimboeuf <jpoimboe@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: Jens Remus <jremus@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-perf-users@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Ilya Leoshkevich <iii@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Peter Zijlstra <peterz@infradead.org>,
        Dylan Hatch <dylanbhatch@google.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>, Weinan Liu <wnliu@google.com>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Arnd Bergmann <arnd@arndb.de>, Indu Bhagat <ibhagatgnu@gmail.com>
Subject: [RFC PATCH v1 05/10] unwind_user: Support CFA based on any register
Date: Thu, 10 Dec 2026 17:54:26 +0100
Message-ID: <20261210165420.4052566-17-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165420.4052566-12-jremus@linux.ibm.com>
References: <20261210165420.4052566-12-jremus@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2mllratGfu7U
 6smdz09+2BiADt2HtKC/OHrnIQZ4agrUJuSgNLWO1NotNduutQbTms4CrtcEQ9I2sWFDJyGQLgV
 GJgseILBAeJ6fPLFYekLQdhhluSnTP/YxLbtCUlh0sffKbKXrz+OaN45t/lM5BkWJB+J72tgt6O
 6FgiEL0ffjcA6bSqC8TVUdkyuqwX1CTcuRymNNnJLzg9DncTtNoR4qLnDi6Zyw0mUCBCuqc88S9
 ZadnMl8lSodedmsgaJqcVWqISoXxA6pdJNnNIGqUb0nLefubT+0VQgBCuOUPHWcjykx36o/ZxCQ
 5NIw//J4fVoIUHaA2efXirTbddHqXNSUCt3ofW2AUrWBxc9oh/03LEe9RjH9a48FrWryXw8O2Rn
 Km3b3GJC2CBKRxcyEJnvaUynVZO9m0Y8nd9++GD4h8gUiHiWvM7tHABPbz8cPDCXVndKFwp5OWe
 JHddC8mmRDNuj7kxDKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2QGawY/DA8u/
 AqrcejnBpKoi+9iSuJw4oVeOuHfrO/D2iNxkAVxrj43dmblaQWSW/1D1V2p6DX8dfCsHl+Uoubc
 uhILRn9DKaJWcMM2aTVzNnzuOrSrZgw=
X-Proofpoint-GUID: DAXFasnnFLlEcrITsEEUVVbluaq5AgWZ
X-Proofpoint-ORIG-GUID: qhoxknY5QXhbZL_WUi5fkuMWEd3l2w-H
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ad956 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=oNWDncMtr7XYCSBshF4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

The minimal DWARF CFI interpreter maps a CFA based on any register
other than SP and FP to DWARF_CFI_CFA_REGISTER with the DWARF register
number in cfa_reg.  On s390, GCC may emit such a CFA in the stack clash
protector, using a scratch register as temporary frame pointer: for
frames larger than a few probe intervals it probes the stack in a loop
in which SP changes by the probe interval on every iteration.

In unwind_user_next_common(), handle UNWIND_USER_CFA_REGISTER by
resolving the base register via unwind_user_get_reg() when
state->regs_valid is set, and adding frame->cfa_off.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 kernel/unwind/user.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 255b8c60ac7e..681d9bf3869f 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -82,6 +82,12 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    get_user_word(&cfa, state->fp, frame->cfa_off, state->ws))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_CFA_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &cfa, frame->cfa_reg))
+			return -EINVAL;
+		cfa += frame->cfa_off;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

