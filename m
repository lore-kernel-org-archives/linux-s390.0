Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921715;
	b=cFGZvz+SchHlUk0xkQ2fc3YYeor19rYmUV9oNTPh82S3tXo0onLlykZ9RGjM2w6/AlGC
	 p/dYh7K1fKPLyTK32y3HOf0ADBU8uK3uvDUlXvD71foFIINAifO0mr3XAmPyaXWOFmDPx
	 CR6R2FZnV7ESLoNqKR+lZTXywNLTTMduOsTDZ3aJAyidoy5hP4CnkjAYD+UwxwcylvReB
	 OG9GpPWoRu3EcwreFsQPcwqv3ayQ8uBsc+Eb6bwvCf46vUMC8Gka9bsVDPmfrdhNwGhm2
	 PZ/wziifQ/EflvxyKUcb9iNpAZCT4vKaM5d0ina7+xYYLo2Wt41T4QhR41ha7/pXnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FnkzYzlZuAmvdEDqFhUKV9hG2ryvMuzeuVomzLALLZ0=;
	b=Fyo3i95pbjTtn6z/iPWg35XRgeQEUnHaHeaI8ev8zb0WFzLXsMGW/Drkm35h2dmbwxM6
	 Vw4cI8ttG0iYtSoe1K7UYTiojG0wEm/zNUFg8+fTwx/hXCcmhoJhWjIwXiMZU8bZhEVlW
	 PbZD7ESykVW8+qtoF1qY7d6MV135n4XlcfbJkbc2Y9PL0J8svd0MZhK3Ba3iMfmjVyQ/I
	 io6nHjkK2/B9ilWkhBhhi6Di24iPCe59OaM3l5TSvAPj2c/MbiSfg0vgWve5bBQqF7W4J
	 f4c/CDwwHQ6OKjJEMry968X+OVUvrd43oPdWZFMPcoxiQ1oLTMold356cIw6KzH41NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GAcAnDEP;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A4F606A331;
	Thu, 10 Dec 2026 16:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A4F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GAcAnDEP
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5IWIM4142864;
	Thu, 10 Dec 2026 16:54:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FnkzYzlZuAmvdEDqF
	hUKV9hG2ryvMuzeuVomzLALLZ0=; b=GAcAnDEPYEC9ZlxDBtWON1cWidlzTqmkd
	qtjcboDkuJusn4+m99ZrAiMfAPg8MUxT7eyHiYchA1TcxEP1GHgeFfpD5TWxI+7h
	KBI3NFMzXQySfQQmElDTEDi2oUybv32LcsfnD+5kiff+tXTZjHeOQQZHKa+8uas9
	P0fvbxiEIRBtgHAfP+wVIDq+5JNX04SbSqEjR9+PM4BW9arZXefTEj2rcoSewjYD
	DEN1l/HMe/UIBR20x6Fq+ACEV5kAixqqeDmy6+2nosuRLWjcE7f7gINuRLkXotWp
	4XoLU46H3zEytOxf1R86trR+o4RDH26M9NS3QTUi5U9OVSazXrDJw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4aa7m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:56 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGPI191052807;
	Thu, 10 Dec 2026 16:54:55 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6ephm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:55 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsrfd14353120
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:53 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 617FB58065;
	Thu, 10 Dec 2026 16:54:53 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 52E7A58056;
	Thu, 10 Dec 2026 16:54:50 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:50 +0000 (GMT)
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
Subject: [RFC PATCH v1 08/10] selftests/perf_events: Support s390 in unwind_user_cfi test
Date: Thu, 10 Dec 2026 17:54:29 +0100
Message-ID: <20261210165420.4052566-20-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX1OxL+5ExSiUy
 wltYS/yZF5C2nMXvakvbeu0sc82KTGtSMuQCzY9yIVj+Rg40H+nfWDQVOt+MVfreJfTNyVBrijD
 o2Fzdpn3kKYYI6SB5JrPqkdiXt9/mDxkaTO9yLjhOwMND/ngY/rbrqfxZbs5T9R1s/rWLuXdAgM
 J5/Y08oilS22ze2FKXeIX45NXvaYK28fT5cy6xotxAsiK5qxiW3d5NUYCmNdnfwPtBNukQvHcIZ
 A/Y/CyOsjo9tKnHsqTW0gT+mNLAIMGqFI/6+qeZoEv+qUWz4y4PAMXI8k/qPGZhRD1czbhkC33k
 mrXulWXRBthFq0yrvGPOD9C4Z1gH9vbmRq9XOHDlY04rWSaKvy7Zyc0cUic1XMWuEFXnsjPEMhS
 DL8bgxWRrmjjDVmnMpUKXZJzRTkOJEN0FKEHL48mc8ulWlBzGvlhzuq9utzaO2f33boEjiMGCH5
 XIzb/JDE8R0vbELMIHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXxSP8RyH4V/cV
 7PXGqNiD6L2uzPHJqw4bqgiBFbNbO1mHJ9sd1gQ8jLofkdv1ndnV5S4aoofWXLobfutCnjR2izA
 WEYtJ9FDHpXROJotiSgrMnPbrbsf6zk=
X-Proofpoint-GUID: gcBT6af5tNWXnqX_cQ8fpEb_fM3eNF63
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1ad960 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=uT8G5hxcB5y49k6xy7sA:9
X-Proofpoint-ORIG-GUID: dZLQpuC6YgHcjWQG2OQpCrH6-RNCDtId
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index fdf6ece237b0..8127cfa1a9b0 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -276,6 +276,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -328,7 +330,7 @@ int main(void)
 	ksft_set_plan(1);
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_test_result_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 	ksft_finished();
 #endif
-- 
2.53.0

