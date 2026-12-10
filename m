Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921702;
	b=UFNWEy2YSmzjjxSk5CBM9QLd+0MrfSV5jdu7B714p+qQOXjog4qqj9wTDP+Z+QxDBfQP
	 kx/Ns6VGW3HteYAQ1H4pjmS2EZJAAsf3b1HRpnnoVxTHt8NtcehBW0z3g+hI663MssK+e
	 +/kJdMMtZ8vkVuhMu5b9pVgS8Xv070UcNl0grEaGV3wWMqYqgX/k3k6VtqaQA/GaVcyvp
	 I2Axb/qC4/02ZOAjSqR3Dt5KgYvLwEGFXChSfxIbL7phSo4bmgsM6TMptuRaKTzkbDOKn
	 he6PXhuXl4j2/WCvezwsYljHX+o8qFgL+ygwwkzSlmIHDkTnX/+5byJTVGC4WgAOrEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=22Zls9/DFqY9jx/q6aSSgFmug9j7AKgCuIe88z2RZTE=;
	b=T4tFVE2ChhxzL+QaIc3cjwn6lzfFBt+fUwBvigKOun6VXWUsg0nWWNPZ74wqEvnOq9pg
	 bUQ/cGbfQ+vthO3Ja91kpypNQMEpeh0g3X8ZvXNIXIz+S+oKM+15bCsxsHWK2lS/j5h7y
	 /S7aMdb5yzG3J3jVxbez8sLG5+ZTlKA/2M5KWO+XP1cs383dU8uKozkGZrMX7Z5Mfx6Og
	 peJXnQX/nqbrLHQjMtu70PyrEH/b0RDcaPU6W4bkSeLlc5R8kvR0Y3+pdKxVpylXybseF
	 CQk5pI0QlAXuC2jr3mSPbnn+kRKvzcIQeDxG2yRomS1vwS9tCw5Bd0j3xI1BJGZwzGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T5rSQ004;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59C5606A687;
	Thu, 10 Dec 2026 16:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59C5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T5rSQ004
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADITpi1844891;
	Thu, 10 Dec 2026 16:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=22Zls9/DFqY9jx/q6
	aSSgFmug9j7AKgCuIe88z2RZTE=; b=T5rSQ004Bvbptf1IlJfyAxe0blbAO/Sx/
	2+sydeKTmqTk2dVulGwkQ6tF8ZNTCpwWJVt/8FdIncINFMD/TWubwkZ2aO7c5Hep
	X1sCtLAcLRqAjFbuUEBH9GuHDfnaU8XT5MroDJkJBIopF8IjrepbJFATV5t7FjMF
	855n87cWHVDwZEqzXC6W9eMlMr2pB4S9aFUJMi+le2jNVDT4bLuOFwxgmnYqVqV3
	rsqyTtDqws5kuat/rYb/qVJkpu2itivEQnXQXGu0nUuxMQ5jrzNtUp+R4ifa2S9u
	0xjeuRBdN4TTSMW2EstbuLVv4GXLYhj31eIaPuN7X+r7L4XhinD9Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r2bxx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:39 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGDDWg656041;
	Thu, 10 Dec 2026 16:54:38 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r1v1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:38 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsaDe58130716
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:36 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9466F58056;
	Thu, 10 Dec 2026 16:54:36 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 75EB958052;
	Thu, 10 Dec 2026 16:54:33 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:33 +0000 (GMT)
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
Subject: [RFC PATCH v1 03/10] unwind_user: Allow unchanged SP when link register is valid
Date: Thu, 10 Dec 2026 17:54:24 +0100
Message-ID: <20261210165420.4052566-15-jremus@linux.ibm.com>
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
X-Proofpoint-GUID: OI4Kmd0cVHfYPB5B5cqJHITjx1KLNjPf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXyEs78BZ7U9vT
 R+/9N+D4vnB/G9DbYYUO08mqp129yGf2lpxZa2M8H4i7OImNHrSVSbpSvrWExzygu5FSARIz7pX
 Qpv/u7ONRwbMBg/Wxf64MOFFjvhIwHNdidE/lnEB94OCHZOLwP6u09/SQtGXTd9FnJtZxz87I9g
 MxgIbh1fbYywGfCUmD8AGr5C05ADkJ2Bl2gwqwoovJ2LhVA7/XzNWgTnkaahmQvJTKYWq1i3APe
 77Hn4jRINz1yCB9eZEALPzw11RIDVPzhx6XLQ7sCM9YVGScGA6HV60Mds+b2ChfSGnqc7AMyEsO
 NMjK6xNfW8CEkpl/dzsCHPfTbjoa1xfHJbnGzZeoxWqlPqYSq+unFL2SsQLO282H78NNawR+MeD
 Rhnln65AZFG1rf7pnld17deF2U66Vru2AeOTb4TDBAjbvTTjAtXFtKLMOAtNettzrkkHZmXK9oV
 r+qD0Pp377THn75/qqg==
X-Proofpoint-ORIG-GUID: ATsfCrsqX3eHXTtRJdQKqLU0jITVTQcv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX5YukW6J8fxwx
 t54WuKnJ1w/tAhApo7Y30/VNxW60cH5xLkn21JKcGxyUOaGy48BS7q8QhwRyd0pSHH3HkFHNf9i
 e83GCbrCaOxcdf151srOU6yCuijx4H0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1ad950 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=xaT71FlqlWmBAhCNgsIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

unwind_user_next_common() verifies that the stack does not grow in the
wrong direction.  It tolerates an unchanged SP only if the RA rule is
UNWIND_USER_REG_SAME, i.e. the RA is still in the link register.

On architectures with a link register this is too restrictive.  In the
topmost frame (or a frame interrupted by a signal) the stack frame may
not have been allocated yet, or may already have been deallocated, in
the function prologue or epilogue.  The caller's SP then equals the
current SP regardless of where the RA is recovered from:

- RA saved in another register, such as on s390, where GCC may save the
  SP, FP, and RA in FPRs in leaf functions.
- RA saved on the stack, but SP not yet adjusted or already restored,
  such as on s390, where the caller provides the register save area.

Allow the SP to be unchanged whenever the link register is valid
(state->ra_valid), by subtracting state->ra_valid (which is either 0
or 1) from the current SP.  ra_valid is only set for the topmost frame
and for a frame interrupted by a signal.  This removes the dependency
on frame->ra_rule.

Also add a comment for the SP word alignment check.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 kernel/unwind/user.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 3994129f5f18..444370cd4259 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -115,14 +115,18 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		return -EINVAL;
 	}
 
-	/* Make sure that stack is not going in wrong direction */
-	if (frame->ra_rule == UNWIND_USER_REG_SAME) {
-		if (!signal && sp < state->sp)
-			return -EINVAL;
-	} else if (!signal && sp <= state->sp) {
+	/*
+	 * Make sure that stack is not going in wrong direction. The SP may
+	 * be unchanged if the frame has not allocated its stack frame yet
+	 * (or has already deallocated it), i.e. in the prologue or epilogue
+	 * of the topmost frame or of a frame interrupted by a signal. Those
+	 * frames have ra_valid set. Subtract ra_valid, which is either 0 or
+	 * 1, to allow an unchanged SP in that case.
+	 */
+	if (!signal && sp <= state->sp - state->ra_valid)
 		return -EINVAL;
-	}
 
+	/* Make sure that the stack pointer is word aligned */
 	if (!signal && (sp & (state->ws - 1)))
 		return -EINVAL;
 
-- 
2.53.0

