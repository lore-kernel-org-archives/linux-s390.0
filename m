Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921716;
	b=nwAl8TQ/g4LVRvmDv1uOqSJjgGtcurkCeeixZXIXtjbOQJc0Tsi4SaxiDc0y0yYb016g
	 UX3Gyv8VZ0hobZsrvvq16Hx4ZqM0PD5up1nHXhSnx3QLSDgoubsuo+ku865aQ4pm0xABL
	 9+lqo2XxdVcNVPXM4faYLYzmUY+hH2l/ep0fXy6pXHpxagN8tQC/hzyAkRXJfOHK6j7wW
	 eVHZgANEVpN8KMIKZla/KKA97X+9Pqi4Wn4JgY50X+wBTZx4KRKhhYii7HPT+0ny3MIy3
	 eog6MIOB6R6nbpSdVo/SgwXSSmEkT/sAa3X9JOQlKu7Ms6hwAcuMipKe30W/tMgdIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bS7pq3jwleVbVfj1YH6tZQk9UU+iog3m1lEe3M300Kk=;
	b=a5yXqBV9SDH2YDxZkTfJ2AMXwQ3u6WlwgL91JBt9/wJlH4zuqIa7L4hzG2MTEHq+Wlb8
	 veezOQCifBOu1FkZMflfyj1Xub9kNF44UPGL9ZFHE3z45Up4ZKon0lrUIf+YINNwQXNox
	 Z52MFnU5F9oeUzb6iwwE4NbH5E0y0mBUh6NGTTvzhwXjQ/WDr0ng+2EdtrsnYf4w98bQs
	 nMuA1KZ7XeSfhLNEjx1I9Mu7J/Nk9AZ0ApFMdV0L3rhNerMqx90nwaxupLeyOhNmkA6Is
	 h0ios6KvGdHg3oonOzQCVKySwahn/zwOwPeKl6ofRV6sZbSq6q3ODk9wewxs3OYNgGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V6YnvmaW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66903606A330;
	Thu, 10 Dec 2026 16:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66903606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V6YnvmaW
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA61uiX073185;
	Thu, 10 Dec 2026 16:55:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=bS7pq3jwleVbVfj1Y
	H6tZQk9UU+iog3m1lEe3M300Kk=; b=V6YnvmaWaOxXg6KsMrrThqgPLqdt0XI3l
	Q2CvZRQ7kR6r35/hwGLDX83mpuBTWGBM4lrNLX4oQxX2kfwq7dmr2X7pAPXU9YWq
	aHObU8KdG4PE7kvWcfY7kESuQpZTotcjscbnYmIhiyN6oA9CWYL48LC/W71Voy5n
	Gds2PSHE8xRjjT939nYBkKIZDmnLnoySO0KN9YjldvA5Q/zeDAT/jci5Y4M5rRke
	kyrEcVZFYpfJR6R1NaFOhyQPPuZhTrqDKb7H3Tdeg8MjP1loyhK2tsVlFA5K7F6f
	lu4lMTVTsk0uNNdwZ/LNsBVJ0o5NN+ba6NAUPXV31MR/odB/P+2ZQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43jevk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:59 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAF9K1v2876917;
	Thu, 10 Dec 2026 16:54:59 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxh90x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:59 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsuuY18285224
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:57 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BB07658052;
	Thu, 10 Dec 2026 16:54:56 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A338A58056;
	Thu, 10 Dec 2026 16:54:53 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:53 +0000 (GMT)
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
Subject: [RFC PATCH v1 09/10] tools/unwind: Decode DWARF CFI in target endianness in verify_unwind
Date: Thu, 10 Dec 2026 17:54:30 +0100
Message-ID: <20261210165420.4052566-21-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX03eGX/ipXj6C
 fTHfevzUsHNN0WiZAO5uQjiiE7h8tOXUJeML0GXhRxn9noBKJVoztrETT9wisDlc0v0wNlBfn3y
 OxcbcqF+EC6nuCoJC/0RgDMQAFIhTLMGj27ReCukaty9rYF7Zedzmkq+lVh51JSW9bkJaZDR/KD
 6b1aJot4UgaCshbmd15DpszEnr89wcryLeVFcQS9sQ+Q6Ju7EmDkEPhEWwrR7Rf95lcVb84hc+0
 xgZBGpQ1OhH+GoqdMH+sUikJ5dRCRUZS5n7h/lSBbx67XtCQuEPV0jnZB3h6lNh9+sSa7umcGy3
 FZLWPVaU63gYOXMqp7IgiehNEADo/l0ILUoBVtytfJYQUHObKx32u4NJ5OuOdptNgac5edV5j5U
 l7ocYK8vRQ1WbTKbQRzWTYi3gbOVVCFjf8RbQUysJUKCTW+BtigpheCR2/efNGmVXplFbFUk3qy
 +Cr49Y2lN9S9Rylp9/Q==
X-Proofpoint-GUID: 8Af-fcpC0g-WO7XJl01eOrPCMSShFTan
X-Proofpoint-ORIG-GUID: tzbG6U40zEfQYKeanc_rkFDkyxve6nSt
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1ad964 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=bKlXhppnfyza_jHMby8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX8w6egZLrzHz5
 N4JEwnKKX3Jyi7ghTamNZgpQmt7NVslN1In4vdtp6Pg8wbDVUc2d/5d1ovl82OWi3YXeke4vWt8
 g6a/gMlDhDvHsyypDCORbVXCjgbliFc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

kernel/unwind/dwarf_cfi.c defines native-endian cfi_get_u16/u32/u64
using __builtin_memcpy.  When tools/unwind compiles dwarf_cfi.c verbatim
into verify_unwind, running on a host whose byte order differs from the
target ELF under inspection (such as an s390 host verifying an x86_64,
aarch64, or riscv64 ELF, or an x86_64 host verifying an s390x ELF)
causes dwarf_cfi.c to decode multi-byte fields in host byte order
instead of target byte order.

Guard cfi_get_u16, cfi_get_u32, and cfi_get_u64 with #ifndef in
kernel/unwind/dwarf_cfi.c so host tools can provide their own
definitions.

In tools/unwind, introduce host_set_target_endianness() and provide
overriding cfi_get_u16/u32/u64 helpers that load the value with memcpy()
and convert it from little- or big-endian, selected at run time.  Set
the byte order per file from the ELF in verify_unwind.cpp.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 kernel/unwind/dwarf_cfi.c      |  6 ++++++
 tools/unwind/dwarf_cfi_host.c  | 38 ++++++++++++++++++++++++++++++++++
 tools/unwind/dwarf_cfi_host.h  |  8 +++++++
 tools/unwind/verify_unwind.cpp |  1 +
 4 files changed, 53 insertions(+)

diff --git a/kernel/unwind/dwarf_cfi.c b/kernel/unwind/dwarf_cfi.c
index 517ccb166bd1..e7ae79980c61 100644
--- a/kernel/unwind/dwarf_cfi.c
+++ b/kernel/unwind/dwarf_cfi.c
@@ -26,6 +26,7 @@
  * emit out-of-line calls to <linux/unaligned.h> helpers under KMSAN/sanitizers
  * and big-endian targets (e.g. s390) decode native-endian .eh_frame fields.
  */
+#ifndef cfi_get_u16
 static __always_inline u16 cfi_get_u16(const u8 *p)
 {
 	u16 val;
@@ -33,7 +34,9 @@ static __always_inline u16 cfi_get_u16(const u8 *p)
 	__builtin_memcpy(&val, p, sizeof(val));
 	return val;
 }
+#endif
 
+#ifndef cfi_get_u32
 static __always_inline u32 cfi_get_u32(const u8 *p)
 {
 	u32 val;
@@ -41,7 +44,9 @@ static __always_inline u32 cfi_get_u32(const u8 *p)
 	__builtin_memcpy(&val, p, sizeof(val));
 	return val;
 }
+#endif
 
+#ifndef cfi_get_u64
 static __always_inline u64 cfi_get_u64(const u8 *p)
 {
 	u64 val;
@@ -49,6 +54,7 @@ static __always_inline u64 cfi_get_u64(const u8 *p)
 	__builtin_memcpy(&val, p, sizeof(val));
 	return val;
 }
+#endif
 
 /* DWARF Call Frame Instruction opcodes */
 #define DW_CFA_nop				0x00
diff --git a/tools/unwind/dwarf_cfi_host.c b/tools/unwind/dwarf_cfi_host.c
index 336ce38107bc..dff9d0ec0c4b 100644
--- a/tools/unwind/dwarf_cfi_host.c
+++ b/tools/unwind/dwarf_cfi_host.c
@@ -6,6 +6,7 @@
  * direct kmem noinstr path.
  */
 
+#include <endian.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
@@ -15,6 +16,43 @@
 
 static const struct host_vma_seg *g_segs;
 static size_t g_nsegs;
+static bool g_target_le = true;
+
+void host_set_target_endianness(bool le)
+{
+	g_target_le = le;
+}
+
+/*
+ * The inspected ELF's byte order may differ from the host's, so override the
+ * native accessors of kernel/unwind/dwarf_cfi.c.
+ */
+static inline u16 cfi_get_u16(const u8 *p)
+{
+	u16 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le16toh(val) : be16toh(val);
+}
+#define cfi_get_u16 cfi_get_u16
+
+static inline u32 cfi_get_u32(const u8 *p)
+{
+	u32 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le32toh(val) : be32toh(val);
+}
+#define cfi_get_u32 cfi_get_u32
+
+static inline u64 cfi_get_u64(const u8 *p)
+{
+	u64 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le64toh(val) : be64toh(val);
+}
+#define cfi_get_u64 cfi_get_u64
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs)
 {
diff --git a/tools/unwind/dwarf_cfi_host.h b/tools/unwind/dwarf_cfi_host.h
index 55676bc880b1..718be7093ab7 100644
--- a/tools/unwind/dwarf_cfi_host.h
+++ b/tools/unwind/dwarf_cfi_host.h
@@ -34,6 +34,14 @@ struct host_vma_seg {
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs);
 
+/**
+ * host_set_target_endianness() - Select the byte order used to decode CFI data
+ * @le: True when the inspected ELF is little-endian, false for big-endian.
+ *
+ * The ELF under inspection may differ in byte order from the host.
+ */
+void host_set_target_endianness(bool le);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 6376182d4c1b..c57a6789c19c 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -553,6 +553,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		errs() << "Unsupported architecture in " << path << "\n";
 		return 1;
 	}
+	host_set_target_endianness(Obj.isLittleEndian());
 
 	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
-- 
2.53.0

