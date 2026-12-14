Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241714;
	b=eti/LAggPzbJtAfLR2qpG5JjlzHeSP4RJWJnJ8pPnA0ycilHsfQSzdCRCX4YFD0SzARG
	 CJEjW+uzLDA1hwrqUZtn29TtByWAxGz55xr4VBM+PRYTVeftJltAha4rF0ofqxo7TAIPt
	 4jAbAbfRYJ5m733MlBZofnOTmYgFwDKM1sqCNR9pR8eKaIkquk+dwQD9l4Y5vPZB4a1Vh
	 NN+2INwg74RJEwmZy4kliuxtYu6tFB1iY30P5T3YVDcDvlCspjy9imV24wD6KU7y42+Z+
	 zw7Wsklc/QD62UcDK3tG/8dkvuCxHAbm8IFbX2U6YBSHGIq39ysQ7OwUxG9TmaUA0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9X0iIDPnJNQrM6/E5smvoB8H6evlgVh9WySwKc2TVBg=;
	b=URTpITueuSeafUjtzR1dUY7BSHHvCFoGNRi0bK7RqWbO0Wm+mVf5IhxhWGQaxDMa7rO/
	 2zHXX50EO0bt9LDBvyVCnCpB+l1TKXEi9FcKh+9t+X7d3bKDIYVcfWEEUOUZoyNq4Xvvg
	 3y2aP1gfDRxYrYju0HFry/ZAScwiE2TxkAPSGNeTxxtup+DqM7JWOJ56lEEC1TshLG5Pi
	 5yGhTCSu8xBSaNvBQ+vdXHY/XagmMpJGiyr8Ui3KptWNI6K2aGAltotDn4lo9bUD6ymrA
	 pHJap6NLB9aZWfHVZw3bmVa5VXie60SM9z9kZOMvEBMvdM0T5GsV2mIEPdcpqWbR5Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L41M83k8;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC4B606A31D;
	Mon, 14 Dec 2026 09:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L41M83k8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V7bo3859330;
	Mon, 14 Dec 2026 09:48:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=9X0iIDPnJNQrM6/E5smvoB8H6evl
	gVh9WySwKc2TVBg=; b=L41M83k8nDny6slMrPEn1zr3+nkMENU3wywbt4+V3ui1
	fUUhKvwIKXAD8WDS0xXkdjAAs73Mg/J5LKX64ehHE5FYBWjQVMR9Zklfyu7PjVVL
	7hgtv1JD91AEhb/NZslyi+YE3IQpOQZIlC1Hj10ficIwVBfQR0rAHdkVYbeHD3vA
	U6EebzoMijB0AFlPr90uuq8ffuquDcOYOcDBb2N87KDYYzMVx3fgNGXM9rOPPZnQ
	ibmr0VJ1YxaM/NjvNvpYfUSwCqKzFXx6keD8PSEAiehfJQw07EM49Szm3hjmILyd
	j8vtcNb9OHgCpiIxYbh4+8S/2lrojAGU89CADlhyhQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfg3un-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:48:16 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YeQU3630396;
	Mon, 14 Dec 2026 09:48:15 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgc627-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:48:15 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE9mESx32637638
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 09:48:14 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A88C58066;
	Mon, 14 Dec 2026 09:48:14 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2335658064;
	Mon, 14 Dec 2026 09:48:11 +0000 (GMT)
Received: from [9.68.17.252] (unknown [9.68.17.252])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 09:48:10 +0000 (GMT)
From: Mete Durlu <meted@linux.ibm.com>
Date: Mon, 14 Dec 2026 10:47:53 +0100
Subject: [PATCH] cpu/hotplug: Reject hotplug state changes for
 non-hotpluggable CPUs
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix_target_state_hotpluggable-v1-1-486e9fd55899@linux.ibm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBG4avIrA04wUrtVYqEaH/jgKgkowji3
 Q1dfov3LkqIgkSf4qKIQ5KsSwaXBQ2TXwKM/LLJVrZhy7UZ5XTqY4C6pF7hplW3eQ/B9zMM1+3
 AbfMeK7woP7aIHPz/3+6+H/Jqv4dvAAAA
X-Change-ID: 20261214-fix_target_state_hotpluggable-149c1968f0e5
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        "H. Peter Anvin" <hpa@zytor.com>,
        Szabina Korbai <szkorbai@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org, x86@kernel.org,
        Mete Durlu <meted@linux.ibm.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: q0AZxqXsIxX1-DKKOO6rlK3SZI1pzADP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX6qj4d6B99okO
 T669BCvgmUIHseUwF8ZsSRs3ahlFYP6zkSW04aGt8yXyHcZku0jnIwW+Rrv0cDGlNHbHZj+npTG
 SUQjnYdneVec8WoCqfrIY6Kx3HYR2yo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX+QU4LMJobGal
 izDNVO3G6Dob+8sCviu4H3T90s7sLoJwhI4u1U0Z0TFsqAafjFueiGoRU9dRxvs6L2HyYUWPa7i
 YgIUhE3HpzfIsEGlNhxqDyCB3iGyLsn0f9ZGhQmf4u3KhUlgUrSzyy1ld/5MSQH5o8IdyF8zFD0
 9wjAlhg3aFh/ZOhf38mKqQfSPQf8kPXpj+QRWjjqJgWswocqXqVtib44Nsr758YZAzCg3QJh8xc
 spyaQUGiTxZATHB+eCvIV6/l0hoRdLTlXu9VpBJu5tun2LxQ4mVD9YvpUl8e7jFrEY8ODotfSUL
 i2sg00/4nB3GmC7g+Sv1zCQdYhs8G/JHfQuxnc+VDl5wlu4vLmzuFBzH4xOfmqt2wAJLYj6+TH9
 KB5mC4SK07luFdSmIB6J2cy9xrY+gEMGwLwkRvlJg5hCKNDkLujUFENgUMyG0+XsM7e2ZIIAIQB
 E+8aq8G3iLm6OotssGA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fbb60 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=1xz42M-pVZvHE76a_b4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: q0AZxqXsIxX1-DKKOO6rlK3SZI1pzADP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

The per-CPU hotplug state attributes (state/target/fail) are created for
every registered CPU device, regardless of whether the architecture
marked that CPU as hotpluggable.  While the regular "online" attribute
is only writable for hotpluggable CPUs, target_store() accepts writes
for any registered CPU and invokes cpu_up()/cpu_down() on it, bypassing
the architecture's decision and allowing non-hotpluggable CPUs to be
taken offline or brought online.

Check cpu->hotpluggable in target_store() and reject the write
if the CPU cannot be hotplugged, mirroring the behaviour of the
regular CPU online/offline interface.

Fixes: 757c989b9994 ("cpu/hotplug: Make target state writeable")
Reported-by: Szabina Korbai <szkorbai@linux.ibm.com>
Signed-off-by: Mete Durlu <meted@linux.ibm.com>
---
Architectures can mark a subset of CPUs as non-hotpluggable,
preventing regular hotplug opertions involving those CPUs.
In its current state hotplug state attribute "target" does not account
for that criteria and allows non-hotpluggable CPUs to be (un)hotplugged.

Given that CPU 0 is unhotpluggable on both s390 and x86 intel;

$ echo 0 > /sys/devices/system/cpu/cpu0/hotplug/target

On s390 this leads to unexpected memory free operations and dumps stack;

[   48.605747]  [<0000037985f7aca0>] vfree.part.0+0x150/0x2a0
[   48.605749] ([<0000037985f7ac9c>] vfree.part.0+0x14c/0x2a0)
[   48.605750]  [<0000037985bd64ee>] __cpu_die+0x14e/0x1d0
[   48.605753]  [<0000037985c1c4ce>] takedown_cpu+0xee/0x170
[   48.605755]  [<0000037985c1d0dc>] cpuhp_invoke_callback+0x11c/0x510
[   48.605758]  [<0000037985c1d55e>] __cpuhp_invoke_callback_range+0x8e/0x1d0
[   48.605761]  [<0000037986c1902a>] _cpu_down.constprop.0+0x16a/0x4b0
[   48.605763]  [<0000037985c1f322>] __cpu_down_maps_locked+0x32/0x40
[   48.605766]  [<0000037985c3ce3e>] work_for_cpu_fn+0x2e/0x50
[   48.605768]  [<0000037985c41dd0>] process_one_work+0x1d0/0x410
[   48.605770]  [<0000037985c437f6>] worker_thread+0x1f6/0x3d0
[   48.605772]  [<0000037985c4f7dc>] kthread+0x12c/0x150
[   48.605773]  [<0000037985bbd008>] __ret_from_fork+0x48/0x180
[   48.605775]  [<0000037986c247fa>] ret_from_fork+0xa/0x30
[   48.605777] Last Breaking-Event-Address:
[   48.605778]  [<0000037985c1afaa>] __warn_printk+0x10a/0x120
[   48.605780] ---[ end trace 0000000000000000 ]---

On my x86 intel laptop, offlining does not seem to be causing
anything, but hotplugging CPU0 again caused a hang. Couldn't capture a
dmesg output but journalctl shows;

kernel: CPU0 failed to report alive state

and

kernel: watchdog: BUG: soft lockup - CPU#12 stuck for 22s! [ServiceWorker t:563977]

Introduce a check for cpu->hotpluggable in target_store() and reject the
write if the CPU cannot be hotplugged, mirroring the behaviour of the
regular CPU online/offline interface.

Not sure if this is the best way to tackle this, another option would be
to fully remove the "target" from the attribute group for CPUs marked
non-hotpluggable. I just chose the least invasive way.

Thank you!
---
 kernel/cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index 376d297a6292..52a021fe8c86 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -2736,9 +2736,12 @@ static ssize_t target_store(struct device *dev, struct device_attribute *attr,
 			    const char *buf, size_t count)
 {
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, dev->id);
+	struct cpu *cpu_device = container_of(dev, struct cpu, dev);
 	struct cpuhp_step *sp;
 	int target, ret;
 
+	if (!cpu_device->hotpluggable)
+		return -EINVAL;
 	ret = kstrtoint(buf, 10, &target);
 	if (ret)
 		return ret;



