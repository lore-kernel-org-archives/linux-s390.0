Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921693;
	b=TgFAMv7NfI1uWhjmOnyDwL9y0v9OjKdc8fFp8Omt0x51xo5vyKedKHcKiwUJub0RZTR3
	 GHx8uMAor98iuRdMB/qp3QyQqQw4TaYe2PKYU4nQay1Lhe2etBu3vr/1nkpQ3eXVpO5Iq
	 qIsT00xFu7f5M68mOWxU9hlNv5bFlR8f8LCP/mDFuBEjQEsSYFMMXK0IyTlFCQLMy88GN
	 uuFEAyL3rXuWS5jv4FT38bTGMjU/mPh2Jax8tO3Sw99w0w6+aTXADNL0OYKUDx4DEvJj9
	 OIPpFeZaGXZ9tHMRE3f6shRLrdToG3bNoLFeTjEdmiUs5ySZ8u+4EtMo+PxQa/Tc3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SGOkrVQ+u0zXOMEWEyZ1FV46yQ/0StjE7Y/zXIRnaYA=;
	b=dvlXGH8SLxRrSPJOmCZniljbWywVdGCnCCdiF+oya73m5+JDsQsA2E3PiNBR6F1R4XP6
	 OOgKAo4gR3NYHXSLB1v8z8qCKZOBK+k5/DD1VNhwFTi4WpNntHEXJGvfBIzCP3FkdaT87
	 6P+UJinBvKWsrURuMXbNY9lQ1rpwwqawWgj4IGdbAFyzr78DiDrLjYT3q0ZUykGxOFI0I
	 +IiSgk7GUBx2KRouXoykXHijIpjeY/MrRhAgx8q/erSQobRzO4SHwytFH+ulQEsOiVtbg
	 zfBWn3pKyqIdX/Xj9TrPtWab1Xq3lF2WW8ISVZBjO+cfBQ3vDwIwzPtPRuyondHJd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="F/TWB+rN";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9683D606A33C;
	Thu, 10 Dec 2026 16:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9683D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F/TWB+rN
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7f4Gc4143707;
	Thu, 10 Dec 2026 16:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SGOkrVQ+u0zXOMEWE
	yZ1FV46yQ/0StjE7Y/zXIRnaYA=; b=F/TWB+rNP4KNMKF0OV9KRQgnnVwxZQGrC
	iPBjGDFFm5hPgL2KJ8LoJhYtcuDLWOnEla692atsKWi1eopjp3JydVwaUTI1utrp
	gB0C4NYv6EevHbePnPDpQcg1fCptDMcz/FvE2QwZ0QPRiundUNSjjKCZg7yp53MY
	QGo8lLntjtydosIYrSYOTxBmX1QTKQmyUZpguUxyad1xBJtmCFH680MaG2t9mMkF
	RWdmwRKOWeB09Q92luWm00FbKV4ew/S02aqg48jLeDqx1BYlmiimqBpbXLXZwRN3
	ZzIRZ+es8zLJM/Rm4ZwJ3N5icqmnON1EBRFvio5XIK9ixT61LDpDg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4aa58-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:36 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE4gX33215906;
	Thu, 10 Dec 2026 16:54:35 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhe8mmt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:35 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGrebY19857990
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:53:40 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34BD358056;
	Thu, 10 Dec 2026 16:54:33 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2491958052;
	Thu, 10 Dec 2026 16:54:30 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:29 +0000 (GMT)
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
Subject: [RFC PATCH v1 02/10] unwind_user: Validate link register when recovering RA from it
Date: Thu, 10 Dec 2026 17:54:23 +0100
Message-ID: <20261210165420.4052566-14-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2BMPsOn4roq7
 pE/kIEyB8goymBJWFlZddZxnpFQdsy6zsqnJI1B8kFNfXFip62/E2nSUfgChBt9wuCAaR15MZiR
 gM26RMOm+GhgyEigtbZXETh20q/NzPnw4OrViT4GXOxCizGeMOsddMkZ98llJAeZJr60giLwLeZ
 x9ammJe+CEarbWIbaCqxUS6W9VAfw/dWXNJS9bbfPSmwsqAXAPpxhjelFUoAaO0ikptHtBzMqi9
 bZK4HC2l37MMjBGto5QfNVY72eDjQdKBCHGrUqdI2JykorqiqjZwaFBSXQrMhSzUGnrdRpIrI0V
 WKA965p4uY905BBu9hByFcIeczUJj39WyFMAfThSnn92DZo2sOD4xXrf60P9kzVQJ+Wg2UAtSj5
 JYxQoOinQNnivxXkehRwNqpEOgjHbHfKlAQDlJZVebiZ2GGRlEJvy4MliGOnQhP/GD7WyedT2n2
 egIfkRCHMUKoMPJBfiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX9jPOpeqpBeX9
 9FyvgefJSy7KRKawFI72Oe9YF42scZ5B3LGJ49Kg+JEjxTedqKH8vlmlqt1XpLKiCLI8iai0wlD
 pjix0Tvnh04EcYMkDHWaVoQihSFRrrs=
X-Proofpoint-GUID: JPjvIF2mrS95XPO4W1VoAtqS76LMJ18e
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1ad94c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=5DYy7fnEPjWwlDgrrcUA:9
X-Proofpoint-ORIG-GUID: 4taYLzCnGmR2XVLIM7nqDPK2XJpr2hXF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

unwind_user_next_common() checks whether state->ra_valid is set during
the stack direction check, before recovering the return address (RA).
The validation of state->ra_valid is specific to recovering the RA when
it is still in the link register (UNWIND_USER_REG_SAME).

Move the check of state->ra_valid to where the RA is obtained for
UNWIND_USER_REG_SAME, detangling it from the stack direction check.

No functional change.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 kernel/unwind/user.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index fd45773002df..3994129f5f18 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -117,7 +117,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 
 	/* Make sure that stack is not going in wrong direction */
 	if (frame->ra_rule == UNWIND_USER_REG_SAME) {
-		if (!state->ra_valid || (!signal && sp < state->sp))
+		if (!signal && sp < state->sp)
 			return -EINVAL;
 	} else if (!signal && sp <= state->sp) {
 		return -EINVAL;
@@ -129,6 +129,8 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 	/* Get the Return Address (RA) */
 	switch (frame->ra_rule) {
 	case UNWIND_USER_REG_SAME:
+		if (!state->ra_valid)
+			return -EINVAL;
 		ra = state->ra;
 		break;
 	case UNWIND_USER_REG_OFFSET:
-- 
2.53.0

