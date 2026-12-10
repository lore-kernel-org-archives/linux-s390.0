Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921687;
	b=FFJMqHWS/Hd9GMpaQWyjUwaLdYQzdjumCuELa0GPku4he6qdgo/gSAAK8x1P8ETrZ0q9
	 Pw+UVGjFsCtONWhM+GNbdPvjEHyGxjrUK1S0FO9UpSf54AfXmVo/9aGKe7d+GG07pJNHf
	 byGhB9j6WVmDtL/WfdaYPxC/0SK013PTyz6ontuhzdAIkEueWa3OWyc0vWsq/X0ONyMBk
	 BwuzmZOAt72zOO393XqGVDAPf7HJH5zf3Iy6ZzewuEf3G8T0wG/iq7jCgucZan8wvhj/X
	 nMOCtVnRvvY3kPTQz8BwFMRlpQ+RJ7OLt9dQA8sC4k1BjvFWxLp+frFmRkGQO7THrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=msOmyV8+wnVhMcbrzMShs3zRJSqcO/fcgNm9J2nMsJk=;
	b=jzOGvPhzix7vWB1YYhNd3QG9Notm3/nYEtq8AIpEd31Knf3Na6GSKmoXq6Yym4mvQb7d
	 0YvsAF5HKhqA8eJFeh+oAQL1jdlJ+rVLYdR7Ae3tzMPVEJudwqccpinIBZQSvJXoAucnm
	 l7ADhNlAsT2XlccsGcFIe2V1B9PIJnCPj6vcz9Hddfzbqq9BLL0QSfd4fw1XykvG7wU0M
	 3zEUGfr2GtALAjRz4CnkCWqW8xQ3nElTvAJhAn96KZn2U4ehr23RzUAI7Dt94iyI8V7wU
	 htEhg3hsYpXgjsxGqNHXF03Dc+olFums68hJ1Kmkq4+E/G+cPrtBt+KnR/jEK/y5u9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VHawKHQx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E106606A31D;
	Thu, 10 Dec 2026 16:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E106606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VHawKHQx
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE309k3495474;
	Thu, 10 Dec 2026 16:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=msOmyV8+wnVhMcbrz
	MShs3zRJSqcO/fcgNm9J2nMsJk=; b=VHawKHQxMb84s6EgXMdZLMwDbXlYf5iVg
	o1mn6xIef3UutT2SggByJCu+0nHFLinjElaqaDGxEYhdnk2ph7XJRLS/c2sVxU47
	84+sTHWBul4ZBJrsmkKY0rhtmeeGX9fQjHm7vJ6BHoMD8PzQWkWD3IG73ekGx2RR
	bpsg4k9OMcUvir3OJfhrBz0WTf+8udtOJuModBvHY028dQwhlA3PVK8lpJ6JfQvN
	Hdkz4r9ou8t/LTpJELdBDdpnllUCLxU6FVLUQ2p6MQdSKxGOJ03OF8SBAQhFzhwS
	xvAk5bbLu6EtYdKJ7qNxsbGRB11ocAhYBwoyFxi2VduNz6tlKarig==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78upbkd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:32 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGTT9u1052802;
	Thu, 10 Dec 2026 16:54:32 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6epfs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:31 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsTOE47645070
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:30 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D78F758056;
	Thu, 10 Dec 2026 16:54:29 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C76B258052;
	Thu, 10 Dec 2026 16:54:26 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:26 +0000 (GMT)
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
Subject: [RFC PATCH v1 01/10] unwind_user: Drop old_sp and rename new_sp to sp
Date: Thu, 10 Dec 2026 17:54:22 +0100
Message-ID: <20261210165420.4052566-13-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6BVbYiCr6/rx
 EOWCPsJxCoJr7fRjjumzaogaHKyppvx857Lj88BEKBjwdUUs4fkWyN2wWv0HTv5FS/Wd2KAzNYe
 8iKhGLaiAxEFTFsKR8Hw17GorjcRVND6cPjZOVbiwSlsYf0yMF1OchXcy86IafQABSk7YysNS9p
 gQE/ueEUrO1+KOfrQBhj8pAbG/EIlfsUPOiH2qBJXDWfDrAhr9kHPAzIF1XzFVb5r//m2sWWAjt
 w8ehCLTCphF1YEycOB7Qo272blC0jZLH+tvUZYTzF6OKsWkn5xlarpvWuyFv5nIG0gyWn3v0dHq
 7avs/XCBGQVeJBv1iczRLqhAXT+8JuS9U3MEumFXUt5jzd4r/ueqn1ZdaOYBYF8PsUFjfWakuVN
 Z3ytoLXiPyq1rEmMWQVM20z0h5j5aO8Y202j4WExvTnKiBDyPR+7PR7IkQPMrzGYq62D39k9Z9L
 qci9F4Y98ayPPgAZtKg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1ad948 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=mLNrsNOBbRrHRWsDM90A:9
X-Proofpoint-GUID: 5rdFRqFZ_uGK6AuWr5DDO9vPzd5RWG21
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX9ORQVVjXm4eN
 AchFsPZ2YT+BSFYbvGBkqh/qpCJsVSQQVWPnWXHZcukgMDsyji07MRNDvFg3nUv+LYlRUSW7LPJ
 qgfIfvuI4SuZwfCPOjiK9V/TgBmDf4w=
X-Proofpoint-ORIG-GUID: zbVhaEt57iasrZLJxVmLCek7ALcIMmfd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

unwind_user_next_common() keeps a copy of the SP of the current frame
in old_sp, while the CFA computation and the stack direction check
use state->sp directly.  state->sp is only updated at the end of the
function, so both always hold the same value.  The recovered SP of the
caller is named new_sp, whereas the recovered RA and FP are named ra
and fp.

Use state->sp consistently for the SP of the current frame, drop old_sp,
and name the recovered SP of the caller sp, like ra and fp.

No functional change.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 kernel/unwind/user.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index fe4c1726e23a..fd45773002df 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -55,8 +55,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 				   const struct unwind_user_frame *frame,
 				   bool signal)
 {
-	unsigned long old_sp = state->sp;
-	unsigned long cfa, new_sp, fp, ra;
+	unsigned long cfa, sp, fp, ra;
 
 	if (signal && state->nr_signals >= UNWIND_USER_MAX_SIGNALS)
 		return -EINVAL;
@@ -94,22 +93,22 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 	/* Get the caller Stack Pointer (SP) */
 	switch (frame->sp_rule) {
 	case UNWIND_USER_REG_SAME:
-		new_sp = cfa;
+		sp = cfa;
 		break;
 	case UNWIND_USER_REG_VAL_OFFSET:
-		new_sp = cfa + frame->sp_off;
+		sp = cfa + frame->sp_off;
 		break;
 	case UNWIND_USER_REG_OFFSET:
-		if (get_user_word(&new_sp, cfa, frame->sp_off, state->ws))
+		if (get_user_word(&sp, cfa, frame->sp_off, state->ws))
 			return -EINVAL;
 		break;
 	case UNWIND_USER_REG_SP_OFFSET:
 		if (!state->sp_valid ||
-		    get_user_word(&new_sp, old_sp, frame->sp_off, state->ws))
+		    get_user_word(&sp, state->sp, frame->sp_off, state->ws))
 			return -EINVAL;
 		break;
 	case UNWIND_USER_REG_FP_OFFSET:
-		if (get_user_word(&new_sp, state->fp, frame->sp_off, state->ws))
+		if (get_user_word(&sp, state->fp, frame->sp_off, state->ws))
 			return -EINVAL;
 		break;
 	default:
@@ -118,13 +117,13 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 
 	/* Make sure that stack is not going in wrong direction */
 	if (frame->ra_rule == UNWIND_USER_REG_SAME) {
-		if (!state->ra_valid || (!signal && new_sp < state->sp))
+		if (!state->ra_valid || (!signal && sp < state->sp))
 			return -EINVAL;
-	} else if (!signal && new_sp <= state->sp) {
+	} else if (!signal && sp <= state->sp) {
 		return -EINVAL;
 	}
 
-	if (!signal && (new_sp & (state->ws - 1)))
+	if (!signal && (sp & (state->ws - 1)))
 		return -EINVAL;
 
 	/* Get the Return Address (RA) */
@@ -138,7 +137,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		break;
 	case UNWIND_USER_REG_SP_OFFSET:
 		if (!state->sp_valid ||
-		    get_user_word(&ra, old_sp, frame->ra_off, state->ws))
+		    get_user_word(&ra, state->sp, frame->ra_off, state->ws))
 			return -EINVAL;
 		break;
 	case UNWIND_USER_REG_FP_OFFSET:
@@ -173,7 +172,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		break;
 	case UNWIND_USER_REG_SP_OFFSET:
 		if (!state->sp_valid ||
-		    get_user_word(&fp, old_sp, frame->fp_off, state->ws))
+		    get_user_word(&fp, state->sp, frame->fp_off, state->ws))
 			return -EINVAL;
 		break;
 	case UNWIND_USER_REG_UNDEFINED:
@@ -184,7 +183,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 	}
 
 	state->ip = ra;
-	state->sp = new_sp;
+	state->sp = sp;
 	state->fp = fp;
 	if (signal)
 		state->nr_signals++;
-- 
2.53.0

