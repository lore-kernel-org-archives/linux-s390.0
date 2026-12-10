Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913793;
	b=vOAFh0THIv2UjMKKRioFLbz2oaFEOkE4lDjN9FP4UutaU3kjHkd/b5ZCUmCXmS6us1ex
	 aOXXq0I3OUndbjyoM+mSoNYiioIRRp/8pKoqqjlo/2WlFvi5bV9P3eGVV9DGNVhCIsO8Y
	 7Vqm/Aw+dBdFGVxnRWJmOMQbQihuPhuqSW4I9ORsOW0wBIzR408bcCUwHHJ5EY1B3Vlg7
	 s1Kq7GFIyZyJLHgICb/H5GeBoXkjw6cPo440NMEDotESsFAAUKVWNXgtfgnWW2vJh4Cj0
	 HkFggR2AeN3Vt6SkWhXmYWJCmEzKZCuDomYVhYKfoln4h72cj4B7fi0/bpNhx+Gb+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GrUAn9aPgwpBUQV8KRPEagYauEgfUnalHsQqwO9ED8I=;
	b=QCiyGDvm7iIA22/wE9GNtm8p7hPpqIq+hUFYkoQZ0vNwl733zSnrLFHURorky327FRvh
	 LqU9Lg+X7xkIgCb1EAB9LpYGWrPo0uaGj0YJvccVj00R43t5NaniZP6oYInX5vcaqbneK
	 oLur2JvV4SvmB1Z6qWE5VQG63jP5HEAVCumkehGAGE2Z7xIae5QzW5p65gfHKdy9ugBjt
	 HorKgBcSNRticAxYOh/dKI18PRXpNUqtxX5V4oVVD2JJxS0IHvQkNGYTDYq5oRM/F1lwX
	 9Hb2bRYLdX3AucqFrYF1b2BRCM/C9TrvLEN5El+OgeJxtyBLgztMzhttwM6xnLtTHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R5xkDh76;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7101F606A682;
	Thu, 10 Dec 2026 14:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7101F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R5xkDh76
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABnaGO3495272;
	Thu, 10 Dec 2026 14:42:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=GrUAn9aPgwpBUQV8K
	RPEagYauEgfUnalHsQqwO9ED8I=; b=R5xkDh76uIRGP8aCCUpytP2i2Z1vzhukm
	mc9i6tK33VftFkfonZaOWOofoCT5Wb8jxNLk2O09BdGBx2ndo1xz/d6zzVtp1+c+
	gTlfAcKkdaL/fGr2RRV8kB2v80rCqdujky7KDBMQUMtslLuxG3vpiuf+uqvhDJ8E
	n14Emgtkf9kcBOf26CB5Bl/yzT/QpPLiBo5MNFDEyqvKvP52D+qNLRp9/ukL/ecV
	fqfzdSNtab2FMojAlAh3zdv0UMOHZNbYaePUO0ssgzCLMbAoyCI5Q6OIrc+wF2RD
	XFaAjBoVN/L6XrO+0qZXl5cgP4Fi78Y5dU4D+0sgl+GjnpDegYKgA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qp58p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:42:56 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnYTu2876917;
	Thu, 10 Dec 2026 14:42:55 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxgs7m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:42:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAEgsB521627600
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 14:42:54 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CB7858054;
	Thu, 10 Dec 2026 14:42:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 187385805A;
	Thu, 10 Dec 2026 14:42:54 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 14:42:54 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 9D139160E61; Thu, 10 Dec 2026 15:42:52 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
Date: Thu, 10 Dec 2026 15:42:37 +0100
Message-ID: <20261210144240.351272-4-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210144240.351272-1-svens@linux.ibm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: MRlk23LN4CEBOOUu2u_f1Eij8Yxgif3y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX0p+IRnNVAQB/
 4TDAcRYLflI496w7/62lgkFrSyXL3pY7pwH9NkWL6mz5OHeuho6ythTMyN0kVm7lZ03+lah/woH
 MWulyuS+PeufawcF53mpoU6WFXESqYzilSbJ3y5Goqo+emY6+ABQ8hYwCC6gnLuK3jQtcVWYUBW
 X8WD86cWpJ0M5V9S/Rdtmh5ovvjxsBZqviuS1JEsS6lzUQGEb6cLnpxIntMzcUC59PBA+rOhP0y
 cNzO9sDTh8yZTST+cUjaIxkpyUTOTfAiK8OiSuIKvjMxMvb3uC98C4xnCiudLsMz0naKG1fgREg
 I3b1ehxAzm+F5hAr4wQJSvy4sj88HLeBuI7XIKUPLWDjN18XbcIVDZcI13ywZ1M5B93trLA4Our
 8GMcz/DMOcVWoDF5eY1+m/sOG12C5Ur17LMcpvHoqIQT4K8RqAUn5JO/7pZOfeFh5gbPsL6w/5z
 U80ke1GYfKPRKjgpQkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX5ONfZnfmiRNl
 /eoU0KUf7rbnK6OCBHrI0mmWoRYBUzeTqEA4j6NLrquo7mEVSp+Oh7a72eJ+LvIzg7QLCzC6HUM
 80jMmmrBU6YBzEzo40p7S27wPl8gNJ8=
X-Proofpoint-GUID: MRlk23LN4CEBOOUu2u_f1Eij8Yxgif3y
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1aba70 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=eLaCrkGXVsoaCSHhUhgA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100057

s390 support for ARM guests supports hardware acceleration for
crypto and other functions. This is implemented by providing a special
memory region than can be accessed via st64bv0. To allow userspace to
utilize this functionality, add a driver to map the accelerator memory
region into the userspace process. Note that the misc device files
are created with permission 0666 so all userspace processes can use
the driver without additional configuration.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 MAINTAINERS                       |   1 +
 drivers/firmware/Kconfig          |  11 ++
 drivers/firmware/Makefile         |   1 +
 drivers/firmware/platform-accel.c | 204 ++++++++++++++++++++++++++++++
 4 files changed, 217 insertions(+)
 create mode 100644 drivers/firmware/platform-accel.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 8ada9098c7c0..8afbb30902d5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24905,6 +24905,7 @@ M:	Sven Schnelle <svens@linux.ibm.com>
 L:	linux-s390@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/firmware/ibm,arm64-accel.yaml
+F:	drivers/firmware/platform-accel.c
 
 SAA6588 RDS RECEIVER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
index 43e2e2a64594..e5cfa4325720 100644
--- a/drivers/firmware/Kconfig
+++ b/drivers/firmware/Kconfig
@@ -299,6 +299,17 @@ config TURRIS_MOX_RWTM_KEYCTL
 
 endif # TURRIS_MOX_RWTM
 
+config PLATFORM_ACCEL
+	tristate "Acceleration driver for arm64"
+	depends on ARM64 || COMPILE_TEST
+	depends on IOMMU_SUPPORT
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
index 000000000000..a7a8983cd4d3
--- /dev/null
+++ b/drivers/firmware/platform-accel.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/module.h>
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
+	struct list_head files;
+	bool present;
+};
+
+struct platform_accel_file {
+	struct address_space *mapping;
+	struct platform_accel *dev;
+	struct list_head list;
+};
+
+static int platform_accel_open(struct inode *inode, struct file *filep)
+{
+	struct miscdevice *misc = filep->private_data;
+	struct platform_accel *dev = container_of(misc, struct platform_accel, misc);
+	struct platform_accel_file *priv;
+	int ret;
+
+	priv = kzalloc_obj(struct platform_accel_file);
+	if (!priv)
+		return -ENOMEM;
+	guard(mutex)(&dev->lock);
+	if (!dev->present) {
+		ret = -ENODEV;
+		goto err_free;
+	}
+	ret = iommu_sva_bind_device_no_iommu(&dev->pdev->dev, current->mm);
+	if (ret)
+		goto err_free;
+	priv->dev = dev;
+	priv->mapping = filep->f_mapping;
+	list_add(&priv->list, &dev->files);
+	filep->private_data = priv;
+	return nonseekable_open(inode, filep);
+err_free:
+	kfree(priv);
+	return ret;
+}
+
+static int platform_accel_release(struct inode *inode, struct file *filep)
+{
+	struct platform_accel_file *priv = filep->private_data;
+
+	guard(mutex)(&priv->dev->lock);
+	list_del(&priv->list);
+	kfree(priv);
+	return 0;
+}
+
+static int platform_accel_mmap_prepare(struct vm_area_desc *desc)
+{
+	struct platform_accel_file *priv = desc->file->private_data;
+	struct platform_accel *dev = priv->dev;
+
+	guard(mutex)(&dev->lock);
+	if (!dev->present)
+		return -ENODEV;
+	if (!vma_desc_test(desc, VMA_SHARED_BIT))
+		return -EINVAL;
+	desc->page_prot = pgprot_device(desc->page_prot);
+	vma_desc_set_flags(desc, VMA_DONTCOPY_BIT, VMA_DONTDUMP_BIT);
+	mmap_action_simple_ioremap(desc, dev->phys_base, dev->phys_size);
+	return 0;
+}
+
+static const struct file_operations platform_accel_fops = {
+	.owner = THIS_MODULE,
+	.open = platform_accel_open,
+	.release = platform_accel_release,
+	.mmap_prepare = platform_accel_mmap_prepare,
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
+	.files = LIST_HEAD_INIT(platform_accel_dev_cpacf.files),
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
+	.files = LIST_HEAD_INIT(platform_accel_dev_dfltcc.files),
+};
+
+static int platform_accel_do_platform_probe(struct platform_device *pdev)
+{
+	struct platform_accel *dev = platform_get_drvdata(pdev);
+	struct resource *res;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -ENODEV;
+	if (!IS_ALIGNED(res->start, PAGE_SIZE))
+		return -EINVAL;
+	if (!IS_ALIGNED(resource_size(res), PAGE_SIZE))
+		return -EINVAL;
+	if (!devm_request_mem_region(&pdev->dev, res->start, resource_size(res), KBUILD_MODNAME))
+		return -EBUSY;
+	dev->phys_base = res->start;
+	dev->phys_size = resource_size(res);
+	dev->pdev = pdev;
+	return 0;
+}
+
+static int platform_accel_probe(struct platform_device *pdev)
+{
+	struct platform_accel *dev;
+	int err;
+
+	dev = (struct platform_accel *)device_get_match_data(&pdev->dev);
+	if (!dev)
+		return -EINVAL;
+	scoped_guard(mutex, &dev->lock) {
+		if (dev->present)
+			return -EBUSY;
+		platform_set_drvdata(pdev, dev);
+		err = platform_accel_do_platform_probe(pdev);
+		if (err) {
+			platform_set_drvdata(pdev, NULL);
+			return err;
+		}
+		dev->present = true;
+	}
+	err = misc_register(&dev->misc);
+	if (!err)
+		return 0;
+	scoped_guard(mutex, &dev->lock) {
+		dev->present = false;
+		dev->pdev = NULL;
+	}
+	platform_set_drvdata(pdev, NULL);
+	return err;
+}
+
+static void platform_accel_remove(struct platform_device *pdev)
+{
+	struct platform_accel *dev = platform_get_drvdata(pdev);
+	struct platform_accel_file *priv, *tmp;
+
+	scoped_guard(mutex, &dev->lock)
+		dev->present = false;
+	misc_deregister(&dev->misc);
+	scoped_guard(mutex, &dev->lock) {
+		list_for_each_entry_safe(priv, tmp, &dev->files, list)
+			unmap_mapping_range(priv->mapping, 0, 0, 1);
+		platform_set_drvdata(pdev, NULL);
+		dev->pdev = NULL;
+	}
+}
+
+static const struct of_device_id platform_accel_of_match[] = {
+	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
+	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, platform_accel_of_match);
+
+static const struct acpi_device_id platform_accel_acpi_match[] = {
+	{ .id = "IBM077A", .driver_data = (kernel_ulong_t)&platform_accel_dev_cpacf },
+	{ .id = "IBM077B", .driver_data = (kernel_ulong_t)&platform_accel_dev_dfltcc },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
+
+static struct platform_driver platform_accel_driver = {
+	.probe = platform_accel_probe,
+	.remove = platform_accel_remove,
+	.driver = {
+		.name = "platform-accel",
+		.of_match_table = platform_accel_of_match,
+		.acpi_match_table = platform_accel_acpi_match,
+	}
+};
+module_platform_driver(platform_accel_driver);
+
+MODULE_AUTHOR("IBM Corporation");
+MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

