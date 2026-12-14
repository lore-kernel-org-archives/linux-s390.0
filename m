Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280993;
	b=3gow5kpPwlQiD1BpywBzfS28uPFgUAPWlBnLuXzplwHfPzMj66tt9rvpntNMlXL8CJID
	 bwkKJF2Ve0vtKlkkdvhWY1crEPeBnm8AX29u3kcQcn9kZH1qrrpn+BTYpBmJF4JtykVtI
	 yRowca+ZzOgbrMOlLxPpcMGZ/rfMLleHA5Q4P7oICePfNbB8Rb+KU7DSRxVr7Vid9qlxv
	 8exWUm5R4P1VunduIb9Qz5gpBTGzYh35Fhar7tfj64F+mWEx63uilbMY0cOiXrJQ+0wP/
	 yhaaMpAh0L6vStkxe8b8+AbK+cvoFyXLFvo0WPUXJScAkkQB0QGnXZbkt5bppoUIh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rVv4llecCieIsSbmfvAPwOKVmx8TUfdosWhbaKW6PZE=;
	b=HCx0QmxaMrtAnrrPOZvMm8FUCG7nRaJJ4gwD//AsOXJAxBYOgAJqAHuJzQpv3QMNhv15
	 g31xoBEyh5stbfUcIn6MmUJjeQDt1HWBHzgv6b9TPJZnYtUmqMbveu9Yf7GcAqnbY161e
	 OPqEDl1POGPYF82ySrFfjgC2UaeSzwfz0JB1z2rxuycxwiGeJNq8beKL7eSG+mfwlOZPu
	 6YZunWlevDLZc2JzTRCiAXfxQL371iKCxPOVeEcRTTiZLgSUTXrw/re7W0LfDAea8OTnk
	 MSV93Z4EMf5yv8E6GzJpHs0XkVMp+5wGfyTv7Tkk6k31AR9/9Wn1rX7zFpbhph8+ndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sy8JFaaF;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754BD606A327;
	Mon, 14 Dec 2026 20:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sy8JFaaF
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJV4BP2480830;
	Mon, 14 Dec 2026 20:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=rVv4llecCieIsSbmf
	vAPwOKVmx8TUfdosWhbaKW6PZE=; b=Sy8JFaaFZCivmVwJmKh1RIwijSzaRV9rt
	Ff7oqJwWEEeAmD/hFQ6uPFLZ6ic9lZkNJqwpARIfygc6TzE3My/d89HKoYh1YHKs
	b0byqNw+b+DlZ1GQUutDB0txC0CllMEJn0S6jSTCezUJFGxooqbsMpG6G8Y/bja6
	wi0BFzdxzNgpPr5Zm8EQTKEBd/NIypNXeHp+q9nyVnMdaiNGki+BeQRBQyNCzdGP
	B6ChNHDa30/axhseUa50ay6/YCQNJUaUqIEcJKsoQlqtli3sXt5MfSPvBa3FybKq
	lUsUsrxmAG4DuUgkQ2rakzXtmr/Cd/QLS8FFGCc9hQhV62gKwWYng==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw3gsw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:43:00 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJJKJG2455958;
	Mon, 14 Dec 2026 20:42:59 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gxj9t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:59 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEKgw1829819602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:42:58 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57F1758043;
	Mon, 14 Dec 2026 20:42:58 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0186F5805E;
	Mon, 14 Dec 2026 20:42:58 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 20:42:57 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id C6590161427; Mon, 14 Dec 2026 21:42:56 +0100 (CET)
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
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
        Sven Schnelle <svens@linux.ibm.com>
Subject: [PATCH v3 3/3] firmware: ibm-sfa: add ARM on s390 accelerator driver
Date: Mon, 14 Dec 2026 21:42:46 +0100
Message-ID: <20261214204250.1165227-4-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214204250.1165227-1-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b2054d4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=pgHQBf83ZyimwBGPOsQA:9
X-Proofpoint-ORIG-GUID: 3CPovgUs7OxcdbFbYwm5K3A0Oj6hgZrc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfX/aphXhOEGr0x
 Se4Mrtnyqaqu/7o/2X2oe9cW18lzXHAflPi8qr4XvUutLYvu7vcW6yMzogn7I0de96CJ93+CF8c
 z64O40diRn+uAT1RLI0N8mqQM+1dg7k=
X-Proofpoint-GUID: 3CPovgUs7OxcdbFbYwm5K3A0Oj6hgZrc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfXz717WEJY6CBO
 Gj0W+NIp/6ceRr722lEr3aiCujtYkXedea0KVZmEBzbVyBdnWynwbvBc6KFbj6/PSGB/s8NrWWS
 C2pafQdnbG7aODxix5rRQL0q47vde0PHGo/6591KDELzB8r7KEsdu4ko7UkXMJBYBUPvYbu0itH
 iW4Q4nUYQDqvZ35YsDttFl9DAVF0goaEsdBCJmA5m4Mmt6866TnkM2tW/L3ma4nxq37ecLE0s/r
 WcKaZEJmWywLCzqIYlZGmE9xzIhXxWuawbxkbxcfIRBJJdpvD6xVEMkmROIq7R9GftM2QvzhAQ3
 /nR4pgCCLijuOQqyHcCAJVlxmikbDd4JAbygsmwTdQo9PYaEaDFj5vQH6OjiEp7bExAqbuTOkwq
 jkzHAvz2nHH/2LaM/WhmeoeHEKbkgVl7CdcwZmteegY33pyl5ZgcK1ZTDTNg1iPxhx2ex5V1a62
 D12tpMaud0LSIH+GNPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140081

s390 support for ARM guests supports hardware acceleration for
crypto and other functions. This is implemented by providing a special
memory region that can be accessed via st64bv0. To allow userspace to
utilize this functionality, add a driver to map the accelerator memory
region into the userspace process. Note that the misc device files
are created with permission 0666 so all userspace processes can use
the driver without additional configuration.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 MAINTAINERS                |   1 +
 drivers/firmware/Kconfig   |  12 ++
 drivers/firmware/Makefile  |   1 +
 drivers/firmware/ibm-sfa.c | 264 +++++++++++++++++++++++++++++++++++++
 4 files changed, 278 insertions(+)
 create mode 100644 drivers/firmware/ibm-sfa.c

diff --git a/MAINTAINERS b/MAINTAINERS
index d34cae326141..cabb3fadc73e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24750,6 +24750,7 @@ M:	Sven Schnelle <svens@linux.ibm.com>
 L:	linux-s390@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
+F:	drivers/firmware/ibm-sfa.c
 
 S390 COMMON I/O LAYER
 M:	Vineeth Vijayan <vneethv@linux.ibm.com>
diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
index 43e2e2a64594..bf20219c43a7 100644
--- a/drivers/firmware/Kconfig
+++ b/drivers/firmware/Kconfig
@@ -299,6 +299,18 @@ config TURRIS_MOX_RWTM_KEYCTL
 
 endif # TURRIS_MOX_RWTM
 
+config IBM_SFA
+	tristate "IBM Specialized-function-assist (SFA) driver"
+	depends on ARM64 || COMPILE_TEST
+	depends on IOMMU_SUPPORT
+	select IOMMU_SVA
+	select IOMMU_API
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
index 50b338313152..a02e2cf5fce0 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -9,6 +9,7 @@ obj-$(CONFIG_DMI)		+= dmi_scan.o
 obj-$(CONFIG_DMI_SYSFS)		+= dmi-sysfs.o
 obj-$(CONFIG_EDD)		+= edd.o
 obj-$(CONFIG_DMIID)		+= dmi-id.o
+obj-$(CONFIG_IBM_SFA)		+= ibm-sfa.o
 obj-$(CONFIG_INTEL_STRATIX10_SERVICE) += stratix10-svc.o
 obj-$(CONFIG_INTEL_STRATIX10_RSU)     += stratix10-rsu.o
 obj-$(CONFIG_ISCSI_IBFT_FIND)	+= iscsi_ibft_find.o
diff --git a/drivers/firmware/ibm-sfa.c b/drivers/firmware/ibm-sfa.c
new file mode 100644
index 000000000000..cdbc0980dd8d
--- /dev/null
+++ b/drivers/firmware/ibm-sfa.c
@@ -0,0 +1,264 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/acpi.h>
+#include <linux/mm.h>
+#include <linux/miscdevice.h>
+#include <linux/iommu.h>
+#include <linux/pgtable.h>
+
+struct sfa {
+	struct platform_device *pdev;
+	resource_size_t phys_size;
+	phys_addr_t phys_base;
+	struct miscdevice misc;
+	struct mutex lock;
+	struct list_head files;
+	u64 devid;
+	bool present;
+	bool allocated;
+};
+
+struct sfa_file {
+	struct address_space *mapping;
+	struct sfa *dev;
+	struct inode *inode;
+	struct list_head list;
+	refcount_t ref;
+	u64 devid;
+};
+
+static void sfa_file_put(struct sfa_file *priv)
+{
+	if (!refcount_dec_and_test(&priv->ref))
+		return;
+	iput(priv->inode);
+	kfree(priv);
+}
+
+static int sfa_open(struct inode *inode, struct file *filep)
+{
+	struct miscdevice *misc = filep->private_data;
+	struct sfa *dev = container_of(misc, struct sfa, misc);
+	struct sfa_file *priv __free(kfree) = NULL;
+
+	priv = kzalloc_obj(struct sfa_file);
+	if (!priv)
+		return -ENOMEM;
+
+	guard(mutex)(&dev->lock);
+
+	if (!dev->present)
+		return -ENODEV;
+
+	refcount_set(&priv->ref, 1);
+	priv->dev = dev;
+	priv->devid = dev->devid;
+	priv->mapping = filep->f_mapping;
+	priv->inode = igrab(filep->f_inode);
+	list_add(&priv->list, &dev->files);
+	filep->private_data = priv;
+	retain_and_null_ptr(priv);
+	return nonseekable_open(inode, filep);
+}
+
+static int sfa_release(struct inode *inode, struct file *filep)
+{
+	struct sfa_file *priv = filep->private_data;
+
+	scoped_guard(mutex, &priv->dev->lock)
+		list_del_init(&priv->list);
+
+	sfa_file_put(priv);
+	return 0;
+}
+
+static int sfa_mapped(unsigned long start, unsigned long end, pgoff_t pgoff,
+		      const struct file *filep, void **vm_private_data)
+{
+	struct sfa_file *priv = filep->private_data;
+	struct sfa *dev = priv->dev;
+
+	guard(mutex)(&dev->lock);
+
+	if (!dev->present || priv->devid != dev->devid)
+		return -ENODEV;
+
+	return iommu_sva_bind_device_no_iommu(&dev->pdev->dev, current->mm);
+}
+
+static const struct vm_operations_struct sfa_vm_ops = {
+	.mapped = sfa_mapped,
+};
+
+static int sfa_mmap_prepare(struct vm_area_desc *desc)
+{
+	struct sfa_file *priv = desc->file->private_data;
+	struct sfa *dev = priv->dev;
+
+	guard(mutex)(&dev->lock);
+
+	if (!dev->present || priv->devid != dev->devid)
+		return -ENODEV;
+
+	if (desc->pgoff != 0)
+		return -EINVAL;
+
+	if (vma_desc_size(desc) > dev->phys_size)
+		return -EINVAL;
+
+	if (!vma_desc_test(desc, VMA_SHARED_BIT))
+		return -EINVAL;
+
+	desc->page_prot = pgprot_device(desc->page_prot);
+	vma_desc_set_flags(desc, VMA_DONTCOPY_BIT);
+	desc->vm_ops = &sfa_vm_ops;
+	mmap_action_simple_ioremap(desc, dev->phys_base, dev->phys_size);
+	return 0;
+}
+
+static const struct file_operations sfa_fops = {
+	.owner = THIS_MODULE,
+	.open = sfa_open,
+	.release = sfa_release,
+	.mmap_prepare = sfa_mmap_prepare,
+};
+
+static struct sfa sfa_dev_cpacf = {
+	.misc = {
+		.name = "ibm-sfa-cpacf",
+		.minor = MISC_DYNAMIC_MINOR,
+		.fops = &sfa_fops,
+		.mode = 0666,
+	},
+	.lock = __MUTEX_INITIALIZER(sfa_dev_cpacf.lock),
+	.files = LIST_HEAD_INIT(sfa_dev_cpacf.files),
+};
+
+static struct sfa sfa_dev_dfltcc = {
+	.misc = {
+		.name = "ibm-sfa-dfltcc",
+		.minor = MISC_DYNAMIC_MINOR,
+		.fops = &sfa_fops,
+		.mode = 0666,
+	},
+	.lock = __MUTEX_INITIALIZER(sfa_dev_dfltcc.lock),
+	.files = LIST_HEAD_INIT(sfa_dev_dfltcc.files),
+};
+
+static int sfa_do_platform_probe(struct platform_device *pdev)
+{
+	struct sfa *dev = platform_get_drvdata(pdev);
+	struct resource *res;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -ENODEV;
+
+	if (!IS_ALIGNED(res->start, PAGE_SIZE))
+		return -EINVAL;
+
+	if (!IS_ALIGNED(resource_size(res), PAGE_SIZE))
+		return -EINVAL;
+
+	if (!devm_request_mem_region(&pdev->dev, res->start, resource_size(res), KBUILD_MODNAME))
+		return -EBUSY;
+
+	dev->phys_base = res->start;
+	dev->phys_size = resource_size(res);
+	dev->pdev = pdev;
+	return 0;
+}
+
+static int sfa_probe(struct platform_device *pdev)
+{
+	struct sfa *dev;
+	int err;
+
+	dev = (struct sfa *)device_get_match_data(&pdev->dev);
+	if (!dev)
+		return -EINVAL;
+
+	scoped_guard(mutex, &dev->lock) {
+		if (dev->allocated)
+			return -EBUSY;
+		platform_set_drvdata(pdev, dev);
+		err = sfa_do_platform_probe(pdev);
+		if (err) {
+			platform_set_drvdata(pdev, NULL);
+			return err;
+		}
+		dev->present = true;
+		dev->allocated = true;
+	}
+
+	err = misc_register(&dev->misc);
+	if (!err)
+		return 0;
+	scoped_guard(mutex, &dev->lock) {
+		dev->present = false;
+		dev->allocated = false;
+		dev->pdev = NULL;
+	}
+
+	platform_set_drvdata(pdev, NULL);
+	return err;
+}
+
+static void sfa_remove(struct platform_device *pdev)
+{
+	struct sfa *dev = platform_get_drvdata(pdev);
+	struct sfa_file *priv;
+
+	scoped_guard(mutex, &dev->lock) {
+		dev->present = false;
+		dev->devid++;
+		platform_set_drvdata(pdev, NULL);
+		dev->pdev = NULL;
+	}
+
+	misc_deregister(&dev->misc);
+
+	while (true) {
+		scoped_guard(mutex, &dev->lock) {
+			if (list_empty(&dev->files)) {
+				dev->allocated = false;
+				return;
+			}
+			priv = list_first_entry(&dev->files, struct sfa_file, list);
+			list_del_init(&priv->list);
+			refcount_inc(&priv->ref);
+		}
+		unmap_mapping_range(priv->mapping, 0, 0, 1);
+		sfa_file_put(priv);
+	}
+}
+
+static const struct of_device_id sfa_of_match[] = {
+	{ .compatible = "ibm,sfa-v1.0-cpacf", .data = &sfa_dev_cpacf },
+	{ .compatible = "ibm,sfa-v1.0-dfltcc", .data = &sfa_dev_dfltcc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, sfa_of_match);
+
+static const struct acpi_device_id sfa_acpi_match[] = {
+	{ .id = "IBM077A", .driver_data = (kernel_ulong_t)&sfa_dev_cpacf },
+	{ .id = "IBM077B", .driver_data = (kernel_ulong_t)&sfa_dev_dfltcc },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, sfa_acpi_match);
+
+static struct platform_driver sfa_driver = {
+	.probe = sfa_probe,
+	.remove = sfa_remove,
+	.driver = {
+		.name = "ibm-sfa",
+		.of_match_table = sfa_of_match,
+		.acpi_match_table = sfa_acpi_match,
+	}
+};
+module_platform_driver(sfa_driver);
+
+MODULE_AUTHOR("IBM Corporation");
+MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

