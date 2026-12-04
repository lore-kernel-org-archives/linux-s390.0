Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395645;
	b=40e/rpPWBqEY3+RADtFeBZhM4T6sd2nxILKIa1esTAECkiRTV29vAQQadwYAlDgSxa3e
	 IHRosr7Vy2mVSzn9JkngX9jAqbM7vskWzSksoWx9C7f+ftg224zpgYVNuFJqAz51hK9Qi
	 /1AePbfjL14NjtxozaKTi+6YViueVYhrGiU69JR/CXw43cJWk7/+xgNTZDp48Fyf/hu8E
	 wPNoysbMhU3ReZmPcGTqPHV/kgyk5+Rx34IIVfntSqbDKADqQ7MWao69QbnKCHr6ESyo8
	 43A5pVz6/batFuUpUkVEnYwbpgkrqvxadkQWmlNJS2hD9Z1zRsmawIxR4WSsgD22Gww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=siFnzTWWBS8JAu8gymoPZWN2aTNwWa2Xk/tN4sooetg=;
	b=VIg+EBCUOun/4/wGH0vk5N+iR8BYllyo6x3yE+EEfBY0Z1n9MtQ6AA9kE2ZZl3T4Jg1W
	 YJAlabue8n+XCzzxcPhCGROW0q63o1zzE1apTO9tZc0vnQiVEO8lrOMJwFv3/rR4oWzuw
	 hVKSkQ4UlXLQObMFiG0J3t221WcuWvMzyWNSuBbhHVk7Kte7ykA1uBWoypsZWBeCkUkue
	 qs1iap09pCk3bYJnotWEfqW6N6exwZFDIv8T+h/U3vitgWPD11bZgJ4SO/7GAXRSuheoH
	 uHPK6vL1F6YnAfhxVqtdXOS2AoOMwQsLCrR6V6VXfmhVq1pteLRUtY1JKW1pcIrwYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tehqGadE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E147F606A322;
	Fri,  4 Dec 2026 14:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E147F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tehqGadE
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYwuB2385794;
	Fri, 4 Dec 2026 14:47:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=siFnzTWWBS8JAu8gy
	moPZWN2aTNwWa2Xk/tN4sooetg=; b=tehqGadEC8icHkP3dIWe4uHfiZq+TaE9h
	5x/Eb4pv9Kr3FTeP/dwkG9KaahqfW7bhOkw/iTit0e5BW38NewIdp2LSenYKRybt
	Nr5si+whMYHOjsLZpt+7Ce0CRLC9eULKwLNrGxDkWgE2nIIt1ki7sObzkNCh2US+
	2g83+AmsRLbd5Tb2i7IgRwsTvPaJ/BFw3thA8Y5lH279gzIV+HXQJKzAy2yhaHIU
	Ot1q3k846V9ZtcO3CR/tc9LxyyGaR4I8Btz8qcm7xd8hVeAqfei4dyz60IkNBgGV
	pCLCLzHzN9Tx3rovMtjVkL6n+gL3bH9D/79ca7tKwFmNp/V+BS3Og==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgetbxt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:47:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYNMv3352516;
	Fri, 4 Dec 2026 14:47:06 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbnggjecf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:47:06 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4El5mf6947478
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:47:05 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90C705804E;
	Fri,  4 Dec 2026 14:47:05 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 30C825803F;
	Fri,  4 Dec 2026 14:47:05 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 14:47:05 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id A9B7C161124; Fri, 04 Dec 2026 15:47:03 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Date: Fri,  4 Dec 2026 15:45:29 +0100
Message-ID: <20261204144529.960326-4-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204144529.960326-1-svens@linux.ibm.com>
References: <20261204144529.960326-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXwzuzVyzef3N8
 QbWV4HCVm2IFzo4r1i6hHj0Ri14TOusDLuGzNbLfiQS52fjRaJ974pYbV5WfiP3xByYj294uzcD
 b2GC80M09X99RjqfTrw0ojx6bQTySFDQXIyvekI6BWY/tT9hNudq+DMsT/mOMiM2Lff36c1L4m2
 lnJlLnv57mnAllWB47HOOSeER8RpHdSLpFlkqqNSlDjrXlakuRjhAhR8Wi6NL4hDNQ0Nv0u8Mc7
 0EecunBBt0n3/Q+zkGEqPr4PdYLkqGgTIlIO6zTVVd5PXYlKXhsVDA7wzf+gVBMDK6d0cF9SqD3
 ZnMyYxGgNPA4m7dQoBBosh4m8aW0pJX7eU56YYe2Vq9YlPIBgceiiTYGnfz9SqwXANUAoreyX2y
 B4CDiLXTuTWUou6LMxxx4BXOcd2icHIXA+/YwPIqqSrPsUUJ3+mETHJz+9awa6du4MRQNtfrWnl
 PRbO5fQ96OxeaSO9eMQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12d26b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=EEAbqSIX0bulX7ZJwloA:9
X-Proofpoint-GUID: c505fDFDVmP8ddi8MmkfyyS8PKc7prfN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX6iae4shoBT9L
 +OxnqDJn1ySnLHLhYwkEtXcgEQryfsqB6L20azfSawYlXoi06aTpGM8puUu5AVuTm5jTZsz9CH9
 PWBtdNmltlpeaYRarrTqRDk8nXTywdo=
X-Proofpoint-ORIG-GUID: c505fDFDVmP8ddi8MmkfyyS8PKc7prfN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058

s390 support for ARM guests supports hardware acceleration for
crypto and other functions. This is implemented by providing a special
memory region that can be accessed via st64bv0. To allow userspace to
utilize this functionality, add a driver to map the accelerator memory
region into the userspace process. Note that the misc device files
are created with permission 0666 so all userspace processes can use
the driver without additional configuration.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 drivers/firmware/Kconfig          |  10 ++
 drivers/firmware/Makefile         |   1 +
 drivers/firmware/platform-accel.c | 168 ++++++++++++++++++++++++++++++
 3 files changed, 179 insertions(+)
 create mode 100644 drivers/firmware/platform-accel.c

diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
index 43e2e2a64594..bc90aa19b5d3 100644
--- a/drivers/firmware/Kconfig
+++ b/drivers/firmware/Kconfig
@@ -299,6 +299,16 @@ config TURRIS_MOX_RWTM_KEYCTL
 
 endif # TURRIS_MOX_RWTM
 
+config PLATFORM_ACCEL
+	tristate "Acceleration driver for arm64"
+	depends on ARM64
+	select IOMMU_SVA
+	help
+	  Say y here to enable the platform driver for providing a userspace
+	  device to utilize acceleration in s390 ARM KVM guests. This works by
+	  providing a misc device which can be used to mmap() the required
+	  memory region and perform functions with st64bv0 on it.
+
 source "drivers/firmware/arm_ffa/Kconfig"
 source "drivers/firmware/arm_rmm/Kconfig"
 source "drivers/firmware/broadcom/Kconfig"
diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
index 50b338313152..c76e84872fc1 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -24,6 +24,7 @@ obj-$(CONFIG_TH1520_AON_PROTOCOL) += thead,th1520-aon.o
 obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
 obj-$(CONFIG_TRUSTED_FOUNDATIONS) += trusted_foundations.o
 obj-$(CONFIG_TURRIS_MOX_RWTM)	+= turris-mox-rwtm.o
+obj-$(CONFIG_PLATFORM_ACCEL)	+= platform-accel.o
 
 obj-y				+= arm_ffa/
 obj-y				+= arm_rmm/
diff --git a/drivers/firmware/platform-accel.c b/drivers/firmware/platform-accel.c
new file mode 100644
index 000000000000..0e77a8243d03
--- /dev/null
+++ b/drivers/firmware/platform-accel.c
@@ -0,0 +1,168 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/module.h>
+#include <linux/mod_devicetable.h>
+#include <linux/platform_device.h>
+#include <linux/acpi.h>
+#include <linux/io.h>
+#include <linux/mm.h>
+#include <linux/miscdevice.h>
+#include <linux/iommu.h>
+#include <linux/cpufeature.h>
+#include <linux/pgtable.h>
+
+struct platform_accel {
+	struct platform_device *pdev;
+	resource_size_t phys_size;
+	phys_addr_t phys_base;
+	struct miscdevice misc;
+	struct mutex lock;
+	bool present;
+};
+
+static int platform_accel_mmap(struct file *filep, struct vm_area_struct *vma)
+{
+	struct miscdevice *misc = filep->private_data;
+	struct platform_accel *dev = container_of(misc, struct platform_accel, misc);
+	int ret = -ENODEV;
+
+	mutex_lock(&dev->lock);
+	if (!dev->present)
+		goto out;
+
+	ret = iommu_sva_bind_device_no_iommu(&dev->pdev->dev, current->mm);
+	if (ret)
+		goto out;
+	vma->vm_page_prot = pgprot_device(vma->vm_page_prot);
+	ret = vm_iomap_memory(vma, dev->phys_base, dev->phys_size);
+out:
+	mutex_unlock(&dev->lock);
+	return ret;
+}
+
+static const struct file_operations platform_accel_fops = {
+	.owner = THIS_MODULE,
+	.open = nonseekable_open,
+	.mmap = platform_accel_mmap,
+};
+
+static struct platform_accel platform_accel_dev_cpacf = {
+	.misc = {
+		.name = "platform-accel-cpacf",
+		.minor = MISC_DYNAMIC_MINOR,
+		.fops = &platform_accel_fops,
+		.mode = 0666,
+	},
+	.lock = __MUTEX_INITIALIZER(platform_accel_dev_cpacf.lock),
+};
+
+static struct platform_accel platform_accel_dev_dfltcc = {
+	.misc = {
+		.name = "platform-accel-dfltcc",
+		.minor = MISC_DYNAMIC_MINOR,
+		.fops = &platform_accel_fops,
+		.mode = 0666,
+	},
+	.lock = __MUTEX_INITIALIZER(platform_accel_dev_dfltcc.lock),
+};
+
+static int platform_accel_do_platform_probe(struct platform_device *pdev)
+{
+	struct platform_accel *dev = platform_get_drvdata(pdev);
+	struct resource *r;
+	void __iomem *ret;
+
+	ret = devm_platform_get_and_ioremap_resource(pdev, 0, &r);
+	if (IS_ERR(ret))
+		return PTR_ERR(ret);
+
+	dev_info(&pdev->dev, "mmio at %pR\n", r);
+	dev->phys_base = r->start;
+	dev->phys_size = resource_size(r);
+	dev->pdev = pdev;
+	return 0;
+}
+
+static int platform_accel_probe(struct platform_device *pdev)
+{
+	struct platform_accel *dev;
+	int err;
+
+	if (!system_supports_ls64_accdata())
+		return -ENODEV;
+
+	dev = (struct platform_accel *)device_get_match_data(&pdev->dev);
+	if (!dev)
+		return -EINVAL;
+
+	mutex_lock(&dev->lock);
+	if (dev->present) {
+		err = -EBUSY;
+		goto out;
+	}
+	platform_set_drvdata(pdev, dev);
+
+	err = platform_accel_do_platform_probe(pdev);
+	if (err)
+		goto err_clear;
+
+	dev->present = true;
+	err = misc_register(&dev->misc);
+	if (err)
+		goto err_cleanup;
+	mutex_unlock(&dev->lock);
+	return 0;
+
+err_cleanup:
+	dev->present = false;
+err_clear:
+	platform_set_drvdata(pdev, NULL);
+out:
+	mutex_unlock(&dev->lock);
+	return err;
+}
+
+static void platform_accel_remove(struct platform_device *pdev)
+{
+	struct platform_accel *dev = platform_get_drvdata(pdev);
+
+	mutex_lock(&dev->lock);
+	misc_deregister(&dev->misc);
+	dev->present = false;
+	platform_set_drvdata(pdev, NULL);
+	dev->pdev = NULL;
+	mutex_unlock(&dev->lock);
+}
+
+static const struct of_device_id platform_accel_of_match[] = {
+	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
+	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
+	{},
+};
+MODULE_DEVICE_TABLE(of, platform_accel_of_match);
+
+#if IS_ENABLED(CONFIG_ACPI)
+static const struct acpi_device_id platform_accel_acpi_match[] = {
+	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
+	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
+	{},
+};
+MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
+#endif
+
+static struct platform_driver platform_accel_driver = {
+	.probe = platform_accel_probe,
+	.remove = platform_accel_remove,
+	.driver = {
+		.name = "platform-accel",
+		.of_match_table = platform_accel_of_match,
+#if IS_ENABLED(CONFIG_ACPI)
+		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
+#endif
+	},
+};
+
+module_platform_driver(platform_accel_driver);
+
+MODULE_AUTHOR("IBM Corporation");
+MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

